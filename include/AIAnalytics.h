#ifndef AI_ANALYTICS_H
#define AI_ANALYTICS_H

#include "Database.h"
#include "User.h"
#include <vector>
#include <map>
#include <memory>
#include <string>

/**
 * AI-Powered Sales Trend Analysis and Prediction
 * Pattern Recognition and Business Intelligence
 */

struct TrendAnalysis {
    std::string period; // "Daily", "Weekly", "Monthly"
    double averageSales;
    double growthRate;
    std::string trend; // "INCREASING", "DECREASING", "STABLE"
    double volatility;
    double predictedNextPeriod;
    
    TrendAnalysis() : averageSales(0.0), growthRate(0.0), volatility(0.0), 
                     predictedNextPeriod(0.0) {}
};

struct CustomerSegmentAnalysis {
    std::string segment; // "VIP", "Premium", "Regular", "New"
    int customerCount;
    double avgPurchaseValue;
    double totalRevenue;
    double revenuePercentage;
    int avgPurchaseFrequency;
    double churnRisk; // 0.0 to 1.0
    
    CustomerSegmentAnalysis() : customerCount(0), avgPurchaseValue(0.0),
                               totalRevenue(0.0), revenuePercentage(0.0),
                               avgPurchaseFrequency(0), churnRisk(0.0) {}
};

struct ProductPerformance {
    int productId;
    std::string productName;
    std::string category;
    int unitsSold;
    double revenue;
    double profitMargin;
    std::string performanceRating; // "EXCELLENT", "GOOD", "AVERAGE", "POOR"
    double growthTrend;
    
    ProductPerformance() : productId(0), unitsSold(0), revenue(0.0),
                          profitMargin(0.0), growthTrend(0.0) {}
};

struct PeakTimeAnalysis {
    int hourOfDay;
    std::string dayOfWeek;
    int transactionCount;
    double avgTransactionValue;
    double revenueContribution;
    
    PeakTimeAnalysis() : hourOfDay(0), transactionCount(0),
                        avgTransactionValue(0.0), revenueContribution(0.0) {}
};

class AIAnalytics {
private:
    Database* db;
    User* currentUser;
    
    /**
     * Calculate linear regression for trend prediction
     */
    std::pair<double, double> calculateLinearRegression(
        const std::vector<double>& x, const std::vector<double>& y);
    
    /**
     * Calculate standard deviation
     */
    double calculateStdDev(const std::vector<double>& data);
    
    /**
     * Detect patterns in time series data
     */
    std::string detectPattern(const std::vector<double>& data);
    
    /**
     * Calculate growth rate
     */
    double calculateGrowthRate(double oldValue, double newValue);
    
public:
    AIAnalytics(User* user);
    ~AIAnalytics();
    
    /**
     * Analyze sales trends over period
     */
    TrendAnalysis analyzeSalesTrend(const std::string& startDate, 
                                    const std::string& endDate,
                                    const std::string& period = "Daily");
    
    /**
     * Predict next period's sales
     */
    double predictNextPeriodSales(int daysBack = 30);
    
    /**
     * Analyze customer segments
     */
    std::vector<CustomerSegmentAnalysis> analyzeCustomerSegments();
    
    /**
     * Get top performing products (by revenue)
     */
    std::vector<ProductPerformance> getTopProducts(int topN = 10);
    
    /**
     * Get top selling products (by units sold)
     */
    std::vector<ProductPerformance> getTopProductsByUnitsSold(int topN = 10);
    
    /**
     * Get most profitable products (by profit margin)
     */
    std::vector<ProductPerformance> getTopProductsByProfit(int topN = 10);
    
    /**
     * Get underperforming products (candidates for discount/removal)
     */
    std::vector<ProductPerformance> getUnderperformingProducts(int topN = 10);
    
    /**
     * Analyze peak shopping times
     */
    std::vector<PeakTimeAnalysis> analyzePeakTimes();
    
    /**
     * Calculate customer lifetime value
     */
    double calculateCustomerLTV(int customerId);
    
    /**
     * Predict customer churn risk
     */
    double predictChurnRisk(int customerId);
    
    /**
     * Get revenue forecast for next N days
     */
    std::map<std::string, double> forecastRevenue(int days = 30);
    
    /**
     * Identify seasonal patterns
     */
    std::map<std::string, double> identifySeasonalPatterns();
    
    /**
     * Get business health score (0-100)
     */
    double getBusinessHealthScore();
    
    /**
     * Display analytics dashboard
     */
    void displayAnalyticsDashboard();
    
    /**
     * Display trend analysis
     */
    void displayTrendAnalysis(const TrendAnalysis& analysis);
    
    /**
     * Display segment analysis
     */
    void displaySegmentAnalysis(const std::vector<CustomerSegmentAnalysis>& segments);
};

#endif // AI_ANALYTICS_H
