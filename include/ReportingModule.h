#ifndef REPORTING_MODULE_H
#define REPORTING_MODULE_H

#include "User.h"
#include "Database.h"
#include <string>
#include <vector>
#include <memory>

/**
 * Report Type Enumeration
 */
enum class ReportType {
    SALES_SUMMARY,
    INVENTORY_STATUS,
    LOW_STOCK,
    EMPLOYEE_PERFORMANCE,
    DAILY_SALES,
    MONTHLY_SALES,
    PRODUCT_PERFORMANCE
};

/**
 * Report Filter
 */
struct ReportFilter {
    std::string startDate;
    std::string endDate;
    int productId;
    int categoryId;
    int userId;
    
    ReportFilter() : productId(-1), categoryId(-1), userId(-1) {}
};

/**
 * Reporting Module
 * Generates various reports and exports them
 */
class ReportingModule {
private:
    Database* db;
    User* currentUser;
    
    /**
     * Validate date format (YYYY-MM-DD)
     */
    bool validateDateFormat(const std::string& date);
    
    /**
     * Validate date range
     */
    bool validateDateRange(const std::string& startDate, const std::string& endDate);
    
public:
    ReportingModule(User* user);
    ~ReportingModule();
    
    /**
     * Generate sales summary report
     * @param startDate Start date (YYYY-MM-DD)
     * @param endDate End date (YYYY-MM-DD)
     * @param viewType 1=Table, 2=Bar Chart, 3=Line Graph, 4=All
     */
    bool generateSalesSummary(const std::string& startDate, const std::string& endDate, int viewType = 1);
    
    /**
     * Generate inventory status report
     */
    bool generateInventoryReport();
    
    /**
     * Generate low stock report
     */
    bool generateLowStockReport();
    
    /**
     * Generate employee performance report
     * @param startDate Start date (YYYY-MM-DD)
     * @param endDate End date (YYYY-MM-DD)
     * @param viewType 1=Table, 2=Bar Chart, 3=All
     */
    bool generateEmployeePerformanceReport(const std::string& startDate, 
                                          const std::string& endDate, int viewType = 1);
    
    /**
     * Generate daily sales report
     */
    bool generateDailySalesReport(const std::string& date);
    
    /**
     * Generate monthly sales report
     * @param month Month (1-12)
     * @param year Year
     * @param viewType 1=Table, 2=Bar Chart, 3=Line Graph, 4=All
     */
    bool generateMonthlySalesReport(int month, int year, int viewType = 1);
    
    /**
     * Generate product performance report
     * @param startDate Start date (YYYY-MM-DD)
     * @param endDate End date (YYYY-MM-DD)
     * @param viewType 1=Table, 2=Bar Chart, 3=All
     */
    bool generateProductPerformanceReport(const std::string& startDate,
                                         const std::string& endDate, int viewType = 1);
    
    /**
     * Export report to CSV
     */
    bool exportToCSV(const std::string& query, const std::string& filename);
    
    /**
     * Export report to text file
     */
    bool exportToText(const std::string& content, const std::string& filename);
    
    /**
     * Display report on console
     */
    void displayReport(const std::string& title, 
                      std::unique_ptr<sql::ResultSet> resultSet);
    
    /**
     * Check if user has permission to view reports
     */
    bool hasReportPermission() const;
    
    /**
     * Get current user (for AI Analytics integration)
     */
    User* getCurrentUser() const { return currentUser; }
};

#endif // REPORTING_MODULE_H
