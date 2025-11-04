#include "AIRecommendations.h"
#include "Utils.h"
#include <iostream>
#include <algorithm>
#include <cmath>
#include <iomanip>
#include <sstream>

AIRecommendations::AIRecommendations(User* user) : currentUser(user) {
    db = Database::getInstance();
    trainModel();
}

AIRecommendations::~AIRecommendations() {
    // No dynamic allocation to clean up
}

bool AIRecommendations::loadPurchaseData() {
    try {
        // Load customer-product purchase matrix from AI view
        std::string query = "SELECT customer_id, product_id, purchase_count "
                           "FROM ai_customer_patterns "
                           "WHERE purchase_count > 0 "
                           "ORDER BY customer_id, purchase_count DESC";
        
        auto result = db->executeQuery(query);
        
        while (result->next()) {
            int customerId = result->getInt("customer_id");
            int productId = result->getInt("product_id");
            double count = result->getDouble("purchase_count");
            
            customerProductMatrix[customerId][productId] = count;
        }
        
        return !customerProductMatrix.empty();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error loading purchase data: " << e.what() << std::endl;
        return false;
    } catch (std::exception& e) {
        std::cerr << "Error loading purchase data: " << e.what() << std::endl;
        return false;
    }
}

bool AIRecommendations::loadAffinityData() {
    try {
        // Load product affinity (frequently bought together) from AI view
        std::string query = "SELECT product1_id, product2_id, co_purchase_count "
                           "FROM ai_product_affinity "
                           "WHERE co_purchase_count > 0 "
                           "ORDER BY co_purchase_count DESC "
                           "LIMIT 1000";
        
        auto result = db->executeQuery(query);
        
        while (result->next()) {
            int product1 = result->getInt("product1_id");
            int product2 = result->getInt("product2_id");
            double score = static_cast<double>(result->getInt("co_purchase_count"));
            
            productAffinityMatrix[product1][product2] = score;
            productAffinityMatrix[product2][product1] = score; // Symmetric
        }
        
        return !productAffinityMatrix.empty();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error loading affinity data: " << e.what() << std::endl;
        return false;
    } catch (std::exception& e) {
        std::cerr << "Error loading affinity data: " << e.what() << std::endl;
        return false;
    }
}

double AIRecommendations::calculateCustomerSimilarity(int customer1, int customer2) {
    // Pearson correlation coefficient
    if (customerProductMatrix.find(customer1) == customerProductMatrix.end() ||
        customerProductMatrix.find(customer2) == customerProductMatrix.end()) {
        return 0.0;
    }
    
    auto& purchases1 = customerProductMatrix[customer1];
    auto& purchases2 = customerProductMatrix[customer2];
    
    // Find common products
    std::vector<int> commonProducts;
    for (const auto& p : purchases1) {
        if (purchases2.find(p.first) != purchases2.end()) {
            commonProducts.push_back(p.first);
        }
    }
    
    if (commonProducts.size() < 2) {
        return 0.0;
    }
    
    // Calculate correlation
    double sum1 = 0, sum2 = 0, sum1Sq = 0, sum2Sq = 0, pSum = 0;        
        size_t n = commonProducts.size();
    
    for (int productId : commonProducts) {
        double rating1 = purchases1[productId];
        double rating2 = purchases2[productId];
        
        sum1 += rating1;
        sum2 += rating2;
        sum1Sq += rating1 * rating1;
        sum2Sq += rating2 * rating2;
        pSum += rating1 * rating2;
    }
    
    double num = pSum - (sum1 * sum2 / n);
    double den = std::sqrt((sum1Sq - sum1 * sum1 / n) * (sum2Sq - sum2 * sum2 / n));
    
    if (den == 0) return 0.0;
    
    return num / den;
}

double AIRecommendations::calculateProductAffinity(int product1, int product2) {
    if (productAffinityMatrix.find(product1) != productAffinityMatrix.end()) {
        auto& affinities = productAffinityMatrix[product1];
        if (affinities.find(product2) != affinities.end()) {
            return affinities[product2];
        }
    }
    return 0.0;
}

std::vector<RecommendationScore> AIRecommendations::getPersonalizedRecommendations(
    int customerId, int topN) {
    
    std::vector<RecommendationScore> recommendations;
    
    try {
        // Use AI customer patterns to get personalized recommendations
        std::string query = 
            "SELECT DISTINCT p.product_id, p.product_name, p.price, "
            "       (SELECT COUNT(*) FROM ai_customer_patterns ap "
            "        WHERE ap.product_id = p.product_id AND ap.customer_id = ?) as already_bought, "
            "       pf.purchase_frequency "
            "FROM products p "
            "LEFT JOIN ai_product_frequency pf ON p.product_id = pf.product_id "
            "WHERE p.stock_quantity > 0 "
            "  AND p.is_active = TRUE "
            "HAVING already_bought = 0 "
            "ORDER BY pf.purchase_frequency DESC, p.price DESC "
            "LIMIT ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, customerId);
        stmt->setInt(2, topN);
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            int productId = result->getInt("product_id");
            std::string name = result->getString("product_name");
            double price = result->getDouble("price");
            double score = result->isNull("purchase_frequency") ? 0.0 : static_cast<double>(result->getInt("purchase_frequency"));
            
            std::ostringstream reason;
            reason << "Popular item ($" << std::fixed << std::setprecision(2) << price << ")";
            
            recommendations.emplace_back(productId, name, score, reason.str());
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting personalized recommendations: " << e.what() << std::endl;
    } catch (std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
    }
    
    return recommendations;
}

std::vector<RecommendationScore> AIRecommendations::getFrequentlyBoughtTogether(
    int productId, int topN) {
    
    std::vector<RecommendationScore> recommendations;
    
    try {
        // Use product affinity data
        std::string query = 
            "SELECT p2.product_id, p2.product_name, p2.price, pa.co_purchase_count "
            "FROM ai_product_affinity pa "
            "JOIN products p2 ON pa.product2_id = p2.product_id "
            "WHERE pa.product1_id = ? "
            "  AND p2.stock_quantity > 0 "
            "  AND p2.is_active = TRUE "
            "ORDER BY pa.co_purchase_count DESC "
            "LIMIT ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, productId);
        stmt->setInt(2, topN);
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            int prodId = result->getInt("product_id");
            std::string name = result->getString("product_name");
            double price = result->getDouble("price");
            int count = result->getInt("co_purchase_count");
            double score = static_cast<double>(count);
            
            std::ostringstream reason;
            reason << "Often bought together (" << count << " times)";
            
            recommendations.emplace_back(prodId, name, score, reason.str());
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting frequently bought together: " << e.what() << std::endl;
    }
    
    return recommendations;
}

std::vector<RecommendationScore> AIRecommendations::getTrendingProducts(int days, int topN) {
    std::vector<RecommendationScore> recommendations;
    
    try {
        std::string query = 
            "SELECT p.product_id, p.product_name, p.price, "
            "       COUNT(si.item_id) as sales_count, "
            "       SUM(si.total) as total_revenue "
            "FROM products p "
            "JOIN sale_items si ON p.product_id = si.product_id "
            "JOIN sales s ON si.sale_id = s.sale_id "
            "WHERE s.created_at >= DATE_SUB(NOW(), INTERVAL ? DAY) "
            "  AND s.sale_status = 'COMPLETED' "
            "  AND p.stock_quantity > 0 "
            "GROUP BY p.product_id, p.product_name, p.price "
            "ORDER BY sales_count DESC, total_revenue DESC "
            "LIMIT ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, days);
        stmt->setInt(2, topN);
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            int productId = result->getInt("product_id");
            std::string name = result->getString("product_name");
            double price = result->getDouble("price");
            int salesCount = result->getInt("sales_count");
            double revenue = result->getDouble("total_revenue");
            
            double score = static_cast<double>(salesCount);
            
            std::ostringstream reason;
            reason << "Trending! " << salesCount << " sold in " << days << " days ($" 
                   << std::fixed << std::setprecision(2) << revenue << " revenue)";
            
            recommendations.emplace_back(productId, name, score, reason.str());
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting trending products: " << e.what() << std::endl;
    }
    
    return recommendations;
}

std::vector<RecommendationScore> AIRecommendations::getCartBasedRecommendations(
    const std::vector<int>& cartProductIds, int topN) {
    
    std::vector<RecommendationScore> recommendations;
    
    if (cartProductIds.empty()) {
        return recommendations;
    }
    
    // Build score map for all products based on cart affinity
    std::map<int, double> productScores;
    std::map<int, std::string> productNames;
    
    try {
        for (int cartProductId : cartProductIds) {
            auto affinityRecs = getFrequentlyBoughtTogether(cartProductId, 20);
            for (const auto& rec : affinityRecs) {
                // Skip if already in cart
                if (std::find(cartProductIds.begin(), cartProductIds.end(), rec.productId) 
                    != cartProductIds.end()) {
                    continue;
                }
                
                productScores[rec.productId] += rec.score;
                productNames[rec.productId] = rec.productName;
            }
        }
        
        // Convert to recommendations
        for (const auto& ps : productScores) {
            std::ostringstream reason;
            reason << "Complements your cart items";
            recommendations.emplace_back(ps.first, productNames[ps.first], ps.second, reason.str());
        }
        
        // Sort by score
        std::sort(recommendations.begin(), recommendations.end(),
                 [](const RecommendationScore& a, const RecommendationScore& b) {
                     return a.score > b.score;
                 });
        
        // Limit to topN
        if (recommendations.size() > static_cast<size_t>(topN)) {
            recommendations.resize(topN);
        }
        
    } catch (std::exception& e) {
        std::cerr << "Error getting cart-based recommendations: " << e.what() << std::endl;
    }
    
    return recommendations;
}

std::vector<RecommendationScore> AIRecommendations::getSimilarProducts(int productId, int topN) {
    std::vector<RecommendationScore> recommendations;
    
    try {
        // Get similar products based on category and price range
        std::string query = 
            "SELECT p2.product_id, p2.product_name, p2.price, "
            "       ABS(p1.price - p2.price) as price_diff "
            "FROM products p1, products p2 "
            "WHERE p1.product_id = ? "
            "  AND p2.product_id != p1.product_id "
            "  AND p2.category_id = p1.category_id "
            "  AND p2.stock_quantity > 0 "
            "  AND p2.is_active = TRUE "
            "ORDER BY price_diff ASC "
            "LIMIT ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, productId);
        stmt->setInt(2, topN);
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            int prodId = result->getInt("product_id");
            std::string name = result->getString("product_name");
            double price = result->getDouble("price");
            double priceDiff = result->getDouble("price_diff");
            
            double score = 100.0 / (1.0 + priceDiff / 100.0); // Higher score for closer price
            
            std::ostringstream reason;
            reason << "Similar product in same category ($" 
                   << std::fixed << std::setprecision(2) << price << ")";
            
            recommendations.emplace_back(prodId, name, score, reason.str());
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting similar products: " << e.what() << std::endl;
    }
    
    return recommendations;
}

bool AIRecommendations::trainModel() {
    try {
        std::cout << "Training AI recommendation model..." << std::endl;
        
        bool purchaseLoaded = loadPurchaseData();
        bool affinityLoaded = loadAffinityData();
        
        if (purchaseLoaded && affinityLoaded) {
            std::cout << "? AI model trained successfully!" << std::endl;
            std::cout << "   - Customer-Product patterns: " << customerProductMatrix.size() << " customers" << std::endl;
            std::cout << "   - Product affinities: " << productAffinityMatrix.size() << " products" << std::endl;
            return true;
        } else {
            std::cout << "??  AI model training incomplete (some data missing)" << std::endl;
            return false;
        }
        
    } catch (std::exception& e) {
        std::cerr << "Error training model: " << e.what() << std::endl;
        return false;
    }
}

void AIRecommendations::displayRecommendations(const std::vector<RecommendationScore>& recommendations) {
    if (recommendations.empty()) {
        std::cout << "\n??  No recommendations available at this time.\n" << std::endl;
        return;
    }
    
    std::cout << "\n========================================" << std::endl;
    std::cout << "  ?? AI PRODUCT RECOMMENDATIONS" << std::endl;
    std::cout << "========================================\n" << std::endl;
    
    int rank = 1;
    for (const auto& rec : recommendations) {
        std::cout << rank << ". " << rec.productName << std::endl;
        std::cout << "   Product ID: " << rec.productId << std::endl;
        std::cout << "   Reason: " << rec.reason << std::endl;
        std::cout << "   Confidence: " << std::fixed << std::setprecision(1) 
                  << (rec.score * 10.0) << "%" << std::endl;
        std::cout << std::endl;
        rank++;
    }
    
    std::cout << "========================================\n" << std::endl;
}
