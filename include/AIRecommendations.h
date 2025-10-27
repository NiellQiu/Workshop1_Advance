#ifndef AI_RECOMMENDATIONS_H
#define AI_RECOMMENDATIONS_H

#include "Product.h"
#include "Database.h"
#include "User.h"
#include <vector>
#include <map>
#include <memory>

/**
 * AI-Powered Product Recommendation Engine
 * Uses Collaborative Filtering and Association Rules
 */

struct RecommendationScore {
    int productId;
    std::string productName;
    double score;
    std::string reason;
    
    RecommendationScore() : productId(0), score(0.0) {}
    RecommendationScore(int id, const std::string& name, double s, const std::string& r)
        : productId(id), productName(name), score(s), reason(r) {}
};

class AIRecommendations {
private:
    Database* db;
    User* currentUser;
    
    // Customer-Product matrix for collaborative filtering
    std::map<int, std::map<int, double>> customerProductMatrix;
    
    // Product affinity scores (frequently bought together)
    std::map<int, std::map<int, double>> productAffinityMatrix;
    
    /**
     * Calculate similarity between two customers
     * Uses Pearson correlation coefficient
     */
    double calculateCustomerSimilarity(int customer1, int customer2);
    
    /**
     * Calculate product affinity score
     */
    double calculateProductAffinity(int product1, int product2);
    
    /**
     * Load customer-product purchase data
     */
    bool loadPurchaseData();
    
    /**
     * Load product affinity data
     */
    bool loadAffinityData();
    
public:
    AIRecommendations(User* user);
    ~AIRecommendations();
    
    /**
     * Get personalized product recommendations for a customer
     * Based on their purchase history and similar customers
     */
    std::vector<RecommendationScore> getPersonalizedRecommendations(
        int customerId, int topN = 5);
    
    /**
     * Get products frequently bought together with given product
     */
    std::vector<RecommendationScore> getFrequentlyBoughtTogether(
        int productId, int topN = 5);
    
    /**
     * Get trending products (most popular recent purchases)
     */
    std::vector<RecommendationScore> getTrendingProducts(
        int days = 30, int topN = 10);
    
    /**
     * Get recommendations based on cart contents
     */
    std::vector<RecommendationScore> getCartBasedRecommendations(
        const std::vector<int>& cartProductIds, int topN = 5);
    
    /**
     * Get similar products (same category, price range)
     */
    std::vector<RecommendationScore> getSimilarProducts(
        int productId, int topN = 5);
    
    /**
     * Train/update the recommendation model
     */
    bool trainModel();
    
    /**
     * Display recommendations in formatted output
     */
    void displayRecommendations(const std::vector<RecommendationScore>& recommendations);
};

#endif // AI_RECOMMENDATIONS_H
