#ifndef AI_FORECASTING_H
#define AI_FORECASTING_H

#include "Product.h"
#include "Database.h"
#include "User.h"
#include <vector>
#include <map>
#include <memory>

/**
 * AI-Powered Inventory Forecasting Engine
 * Uses Time Series Analysis and Moving Averages
 */

struct ForecastResult {
    int productId;
    std::string productName;
    int currentStock;
    int predictedDemand7Days;
    int predictedDemand30Days;
    int recommendedOrderQuantity;
    std::string urgency; // "CRITICAL", "HIGH", "MEDIUM", "LOW"
    double confidenceScore;
    
    ForecastResult() : productId(0), currentStock(0), predictedDemand7Days(0),
                      predictedDemand30Days(0), recommendedOrderQuantity(0),
                      confidenceScore(0.0) {}
};

struct SeasonalPattern {
    double januaryIndex;
    double februaryIndex;
    double marchIndex;
    double aprilIndex;
    double mayIndex;
    double juneIndex;
    double julyIndex;
    double augustIndex;
    double septemberIndex;
    double octoberIndex;
    double novemberIndex;
    double decemberIndex;
    
    SeasonalPattern() {
        januaryIndex = februaryIndex = marchIndex = aprilIndex = 1.0;
        mayIndex = juneIndex = julyIndex = augustIndex = 1.0;
        septemberIndex = octoberIndex = novemberIndex = decemberIndex = 1.0;
    }
};

class AIForecasting {
private:
    Database* db;
    User* currentUser;
    
    // Historical sales data: product_id -> [(date, quantity)]
    std::map<int, std::vector<std::pair<std::string, int>>> salesHistory;
    
    // Seasonal patterns: product_id -> SeasonalPattern
    std::map<int, SeasonalPattern> seasonalPatterns;
    
    /**
     * Calculate moving average
     */
    double calculateMovingAverage(const std::vector<int>& data, int window);
    
    /**
     * Calculate exponential moving average
     */
    double calculateEMA(const std::vector<int>& data, double alpha = 0.3);
    
    /**
     * Detect trend (increasing, decreasing, stable)
     */
    std::string detectTrend(const std::vector<int>& data);
    
    /**
     * Calculate seasonal index for given month
     */
    double calculateSeasonalIndex(int productId, int month);
    
    /**
     * Load historical sales data
     */
    bool loadSalesHistory(int days = 90);
    
    /**
     * Detect seasonal patterns
     */
    bool detectSeasonality(int productId);
    
public:
    AIForecasting(User* user);
    ~AIForecasting();
    
    /**
     * Forecast demand for next N days
     */
    ForecastResult forecastDemand(int productId, int days = 30);
    
    /**
     * Get reorder recommendations for all products
     */
    std::vector<ForecastResult> getReorderRecommendations();
    
    /**
     * Get critical stock alerts (urgent restocking needed)
     */
    std::vector<ForecastResult> getCriticalStockAlerts();
    
    /**
     * Predict stockout date for a product
     */
    std::string predictStockoutDate(int productId);
    
    /**
     * Get optimal order quantity (Economic Order Quantity)
     */
    int calculateOptimalOrderQty(int productId, double annualDemand, 
                                 double orderCost, double holdingCost);
    
    /**
     * Train forecasting model with historical data
     */
    bool trainModel();
    
    /**
     * Display forecast results
     */
    void displayForecast(const std::vector<ForecastResult>& forecasts);
};

#endif // AI_FORECASTING_H
