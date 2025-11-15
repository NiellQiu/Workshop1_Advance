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
     */
    bool generateSalesSummary(const std::string& startDate, const std::string& endDate);
    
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
     */
    bool generateEmployeePerformanceReport(const std::string& startDate, 
                                          const std::string& endDate);
    
    /**
     * Generate daily sales report
     */
    bool generateDailySalesReport(const std::string& date);
    
    /**
     * Generate monthly sales report
     */
    bool generateMonthlySalesReport(int month, int year);
    
    /**
     * Generate product performance report
     */
    bool generateProductPerformanceReport(const std::string& startDate,
                                         const std::string& endDate);
    
    /**
     * Export report to CSV
     */
    bool exportToCSV(const std::string& query, const std::string& filename);
    
    /**
     * Export report to CSV with custom headers and formatted data
     */
    bool exportToCSV(const std::string& query, const std::vector<std::string>& headers, 
                     const std::string& filename, bool formatCurrency = false);
    
    /**
     * Export report to text file
     */
    bool exportToText(const std::string& content, const std::string& filename);
    
    /**
     * Generate sales comparison report (month-over-month)
     * Uses advanced SQL: subqueries, CASE statements, UNION
     */
    bool generateSalesComparisonReport(int month, int year);
    
    /**
     * Calculate statistical summary from revenue data
     */
    void printStatisticalSummary(const std::vector<double>& revenues, const std::string& label);
    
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
