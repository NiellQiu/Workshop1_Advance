#include "AIForecasting.h"
#include "Utils.h"
#include <iostream>
#include <algorithm>
#include <cmath>
#include <iomanip>
#include <sstream>

AIForecasting::AIForecasting(User* user) : currentUser(user) {
    db = Database::getInstance();
    trainModel();
}

AIForecasting::~AIForecasting() {
    // No dynamic allocation to clean up
}

double AIForecasting::calculateMovingAverage(const std::vector<int>& data, int window) {
    if (data.empty() || window <= 0) return 0.0;
    
    int n = std::min(window, static_cast<int>(data.size()));
    double sum = 0.0;
    
    for (int i = static_cast<int>(data.size()) - n; i < static_cast<int>(data.size()); i++) {
        sum += data[i];
    }
    
    return sum / n;
}

double AIForecasting::calculateEMA(const std::vector<int>& data, double alpha) {
    if (data.empty()) return 0.0;
    if (data.size() == 1) return data[0];
    
    double ema = data[0];
    for (int i = 1; i < static_cast<int>(data.size()); i++) {
        ema = alpha * data[i] + (1 - alpha) * ema;
    }
    
    return ema;
}

std::string AIForecasting::detectTrend(const std::vector<int>& data) {
    if (data.size() < 2) return "STABLE";
    
    // Calculate linear trend
    double sumX = 0, sumY = 0, sumXY = 0, sumX2 = 0;        
        size_t n = data.size();
    
    for (int i = 0; i < n; i++) {
        sumX += i;
        sumY += data[i];
        sumXY += i * data[i];
        sumX2 += i * i;
    }
    
    double slope = (n * sumXY - sumX * sumY) / (n * sumX2 - sumX * sumX);
    
    if (slope > 0.1) return "INCREASING";
    if (slope < -0.1) return "DECREASING";
    return "STABLE";
}

double AIForecasting::calculateSeasonalIndex(int productId, int month) {
    // Simplified seasonal index (in real implementation, this would use historical data)
    // Luxury retail typically sees higher sales in Nov-Dec (holiday season)
    
    std::map<int, double> seasonalFactors = {
        {1, 0.9}, {2, 0.85}, {3, 0.95}, {4, 1.0},
        {5, 0.95}, {6, 0.9}, {7, 0.85}, {8, 0.9},
        {9, 1.0}, {10, 1.1}, {11, 1.3}, {12, 1.4}
    };
    
    return seasonalFactors[month];
}

bool AIForecasting::loadSalesHistory(int days) {
    try {
        std::string query = 
            "SELECT si.product_id, DATE(s.created_at) as sale_date, "
            "       SUM(si.quantity) as daily_quantity "
            "FROM sale_items si "
            "JOIN sales s ON si.sale_id = s.sale_id "
            "WHERE s.created_at >= DATE_SUB(NOW(), INTERVAL ? DAY) "
            "  AND s.sale_status = 'COMPLETED' "
            "GROUP BY si.product_id, DATE(s.created_at) "
            "ORDER BY si.product_id, sale_date";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, days);
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            int productId = result->getInt("product_id");
            std::string date = result->getString("sale_date");
            int quantity = result->getInt("daily_quantity");
            
            salesHistory[productId].push_back({date, quantity});
        }
        
        return !salesHistory.empty();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error loading sales history: " << e.what() << std::endl;
        return false;
    }
}

bool AIForecasting::detectSeasonality(int productId) {
    // Simplified seasonality detection
    // In real implementation, this would use FFT or autocorrelation
    return true; // Assume seasonality exists
}

ForecastResult AIForecasting::forecastDemand(int productId, int days) {
    ForecastResult forecast;
    forecast.productId = productId;
    
    try {
        // Get product info
        std::string query = "SELECT product_name, stock_quantity FROM products WHERE product_id = ?";
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, productId);
        auto result = stmt->executeQuery();
        
        if (result->next()) {
            forecast.productName = result->getString("product_name");
            forecast.currentStock = result->getInt("stock_quantity");
        }
        
        // Get sales history from AI view
        std::vector<int> dailySales;
        if (salesHistory.find(productId) != salesHistory.end()) {
            for (const auto& sale : salesHistory[productId]) {
                dailySales.push_back(sale.second);
            }
        }
        
        if (dailySales.empty()) {
            // No historical data, use conservative estimate
            forecast.predictedDemand7Days = 5;
            forecast.predictedDemand30Days = 20;
            forecast.confidenceScore = 0.3;
        } else {
            // Calculate moving average and exponential smoothing
            double ma7 = calculateMovingAverage(dailySales, 7);
            double ema = calculateEMA(dailySales, 0.3);
            
            // Predict demand
            double avgDailyDemand = (ma7 + ema) / 2.0;
            forecast.predictedDemand7Days = static_cast<int>(std::ceil(avgDailyDemand * 7));
            forecast.predictedDemand30Days = static_cast<int>(std::ceil(avgDailyDemand * 30));
            
            // Confidence based on data availability
            forecast.confidenceScore = std::min(0.95, dailySales.size() / 30.0);
        }
        
        // Calculate recommended order quantity
        int leadTimeDemand = forecast.predictedDemand7Days; // Assume 7-day lead time
        int safetyStock = static_cast<int>(std::ceil(leadTimeDemand * 0.5)); // 50% safety stock
        forecast.recommendedOrderQuantity = std::max(0, 
            leadTimeDemand + safetyStock - forecast.currentStock);
        
        // Determine urgency
        if (forecast.currentStock <= 0) {
            forecast.urgency = "CRITICAL";
        } else if (forecast.currentStock < forecast.predictedDemand7Days) {
            forecast.urgency = "HIGH";
        } else if (forecast.currentStock < forecast.predictedDemand30Days) {
            forecast.urgency = "MEDIUM";
        } else {
            forecast.urgency = "LOW";
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error forecasting demand: " << e.what() << std::endl;
    }
    
    return forecast;
}

std::vector<ForecastResult> AIForecasting::getReorderRecommendations() {
    std::vector<ForecastResult> recommendations;
    
    try {
        // Get all active products
        std::string query = "SELECT product_id FROM products WHERE is_active = TRUE";
        auto result = db->executeQuery(query);
        
        while (result->next()) {
            int productId = result->getInt("product_id");
            ForecastResult forecast = forecastDemand(productId, 30);
            
            // Only include if reorder is needed
            if (forecast.recommendedOrderQuantity > 0) {
                recommendations.push_back(forecast);
            }
        }
        
        // Sort by urgency and quantity needed
        std::sort(recommendations.begin(), recommendations.end(),
                 [](const ForecastResult& a, const ForecastResult& b) {
                     std::map<std::string, int> urgencyPriority = {
                         {"CRITICAL", 4}, {"HIGH", 3}, {"MEDIUM", 2}, {"LOW", 1}
                     };
                     if (urgencyPriority[a.urgency] != urgencyPriority[b.urgency]) {
                         return urgencyPriority[a.urgency] > urgencyPriority[b.urgency];
                     }
                     return a.recommendedOrderQuantity > b.recommendedOrderQuantity;
                 });
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting reorder recommendations: " << e.what() << std::endl;
    }
    
    return recommendations;
}

std::vector<ForecastResult> AIForecasting::getCriticalStockAlerts() {
    std::vector<ForecastResult> alerts;
    
    auto allRecommendations = getReorderRecommendations();
    
    for (const auto& forecast : allRecommendations) {
        if (forecast.urgency == "CRITICAL" || forecast.urgency == "HIGH") {
            alerts.push_back(forecast);
        }
    }
    
    return alerts;
}

std::string AIForecasting::predictStockoutDate(int productId) {
    try {
        ForecastResult forecast = forecastDemand(productId, 30);
        
        if (forecast.currentStock <= 0) {
            return "OUT OF STOCK NOW";
        }
        
        if (forecast.predictedDemand7Days <= 0) {
            return "No stockout predicted (no demand)";
        }
        
        double avgDailyDemand = forecast.predictedDemand7Days / 7.0;
        int daysUntilStockout = static_cast<int>(forecast.currentStock / avgDailyDemand);
        
        if (daysUntilStockout <= 0) {
            return "OUT OF STOCK NOW";
        } else if (daysUntilStockout < 7) {
            return "Within " + std::to_string(daysUntilStockout) + " days (URGENT!)";
        } else if (daysUntilStockout < 30) {
            return "Within " + std::to_string(daysUntilStockout) + " days";
        } else {
            return "More than 30 days (SAFE)";
        }
        
    } catch (const std::exception&) {
        return "Unable to predict";
    }
}

int AIForecasting::calculateOptimalOrderQty(int productId, double annualDemand,
                                             double orderCost, double holdingCost) {
    // Economic Order Quantity (EOQ) formula
    // EOQ = sqrt((2 * D * S) / H)
    // D = annual demand, S = order cost, H = holding cost per unit per year
    
    if (holdingCost <= 0) return 0;
    
    double eoq = std::sqrt((2.0 * annualDemand * orderCost) / holdingCost);
    return static_cast<int>(std::ceil(eoq));
}

bool AIForecasting::trainModel() {
    try {
        std::cout << "Training AI forecasting model..." << std::endl;
        
        bool salesLoaded = loadSalesHistory(90); // 90 days of history
        
        if (salesLoaded) {
            std::cout << "[OK] AI forecasting model trained successfully!" << std::endl;
            std::cout << "   - Products with sales history: " << salesHistory.size() << std::endl;
            return true;
        } else {
            std::cout << "[!] AI forecasting model: No historical sales data found" << std::endl;
            return true; // Still allow to continue
        }
        
    } catch (std::exception& e) {
        std::cerr << "Error training forecasting model: " << e.what() << std::endl;
        return true; // Still allow to continue
    }
}

void AIForecasting::displayForecast(const std::vector<ForecastResult>& forecasts) {
    if (forecasts.empty()) {
        std::cout << "\n[!] No forecast data available.\n" << std::endl;
        return;
    }
    
    std::cout << "\n========================================" << std::endl;
    std::cout << "  [AI] INVENTORY FORECAST" << std::endl;
    std::cout << "========================================\n" << std::endl;
    
    for (const auto& forecast : forecasts) {
        std::string urgencyIcon;
        if (forecast.urgency == "CRITICAL") urgencyIcon = "[!!!]";
        else if (forecast.urgency == "HIGH") urgencyIcon = "[!!]";
        else if (forecast.urgency == "MEDIUM") urgencyIcon = "[!]";
        else urgencyIcon = "[OK]";
        
        std::cout << urgencyIcon << " " << forecast.productName << std::endl;
        std::cout << "   Product ID: " << forecast.productId << std::endl;
        std::cout << "   Current Stock: " << forecast.currentStock << " units" << std::endl;
        std::cout << "   Predicted Demand (7 days): " << forecast.predictedDemand7Days << " units" << std::endl;
        std::cout << "   Predicted Demand (30 days): " << forecast.predictedDemand30Days << " units" << std::endl;
        std::cout << "   Recommended Order: " << forecast.recommendedOrderQuantity << " units" << std::endl;
        std::cout << "   Urgency: " << forecast.urgency << std::endl;
        std::cout << "   Confidence: " << std::fixed << std::setprecision(1) 
                  << (forecast.confidenceScore * 100.0) << "%" << std::endl;
        std::cout << std::endl;
    }
    
    std::cout << "========================================\n" << std::endl;
}
