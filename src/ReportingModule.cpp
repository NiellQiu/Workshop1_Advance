#include "ReportingModule.h"
#include "Utils.h"
#include <iostream>
#include <fstream>
#include <sstream>
#include <iomanip>
#include <regex>

ReportingModule::ReportingModule(User* user) : db(nullptr), currentUser(user) {
    try {
        db = Database::getInstance();
        if (!db) {
            std::cerr << "Error: Failed to get database instance" << std::endl;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error initializing ReportingModule: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error initializing ReportingModule" << std::endl;
    }
}

ReportingModule::~ReportingModule() {
}

bool ReportingModule::validateDateFormat(const std::string& date) {
    return Utils::isValidDate(date);
}

bool ReportingModule::validateDateRange(const std::string& startDate, const std::string& endDate) {
    try {
        if (!validateDateFormat(startDate) || !validateDateFormat(endDate)) {
            std::cerr << "Error: Invalid date format. Use YYYY-MM-DD" << std::endl;
            return false;
        }
        
        if (startDate > endDate) {
            std::cerr << "Error: Start date must be before end date" << std::endl;
            return false;
        }
        
        return true;
    } catch (...) {
        return false;
    }
}

bool ReportingModule::generateSalesSummary(const std::string& startDate, 
                                          const std::string& endDate) {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (!validateDateRange(startDate, endDate)) {
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT "
                          "DATE(created_at) as sale_date, "
                          "COUNT(*) as total_sales, "
                          "SUM(total_amount) as total_revenue, "
                          "SUM(discount_amount) as total_discounts, "
                          "SUM(tax_amount) as total_tax, "
                          "AVG(total_amount) as avg_sale "
                          "FROM sales "
                          "WHERE DATE(created_at) BETWEEN ? AND ? "
                          "AND sale_status = 'COMPLETED' "
                          "GROUP BY DATE(created_at) "
                          "ORDER BY DATE(created_at)";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, startDate);
        pstmt->setString(2, endDate);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        std::cout << "\n========== SALES SUMMARY REPORT ==========" << std::endl;
        std::cout << "Period: " << startDate << " to " << endDate << std::endl;
        std::cout << "===========================================" << std::endl;
        
        std::vector<std::string> headers = {"Date", "Sales Count", "Total Revenue", "Discounts", "Tax", "Avg Sale"};
        std::vector<int> widths = {12, 12, 15, 12, 12, 12};
        
        Utils::printTableHeader(headers, widths);
        
        double grandTotal = 0.0;
        double totalDiscounts = 0.0;
        double totalTax = 0.0;
        int totalSalesCount = 0;
        
        while (res && res->next()) {
            double revenue = res->getDouble("total_revenue");
            double discounts = res->getDouble("total_discounts");
            double tax = res->getDouble("total_tax");
            int salesCount = res->getInt("total_sales");
            
            totalSalesCount += salesCount;
            grandTotal += revenue;
            totalDiscounts += discounts;
            totalTax += tax;
            
            std::vector<std::string> row = {
                res->getString("sale_date"),
                std::to_string(salesCount),
                Utils::formatCurrency(revenue),
                Utils::formatCurrency(discounts),
                Utils::formatCurrency(tax),
                Utils::formatCurrency(res->getDouble("avg_sale"))
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        std::cout << "\n=== SUMMARY ===" << std::endl;
        std::cout << "Total Sales Count: " << totalSalesCount << std::endl;
        std::cout << "Total Revenue: " << Utils::formatCurrency(grandTotal) << std::endl;
        std::cout << "Total Discounts: " << Utils::formatCurrency(totalDiscounts) << std::endl;
        std::cout << "Total Tax: " << Utils::formatCurrency(totalTax) << std::endl;
        if (totalSalesCount > 0) {
            std::cout << "Average Sale Value: " << Utils::formatCurrency(grandTotal / totalSalesCount) << std::endl;
        }
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating sales summary" << std::endl;
        return false;
    }
}

bool ReportingModule::generateInventoryReport() {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT "
                          "p.product_id, "
                          "p.barcode, "
                          "p.product_name, "
                          "c.category_name, "
                          "p.price, "
                          "p.cost, "
                          "p.stock_quantity, "
                          "p.reorder_level, "
                          "(p.price * p.stock_quantity) as inventory_value, "
                          "((p.price - p.cost) / p.price * 100) as profit_margin "
                          "FROM products p "
                          "LEFT JOIN categories c ON p.category_id = c.category_id "
                          "WHERE p.is_active = TRUE "
                          "ORDER BY p.product_name";
        
        auto res = db->executeQuery(query);
        
        if (!res) {
            return false;
        }
        
        std::cout << "\n========== INVENTORY STATUS REPORT ==========" << std::endl;
        std::cout << "Generated: " << Utils::getCurrentDateTime() << std::endl;
        std::cout << "=============================================" << std::endl;
        
        std::vector<std::string> headers = {"ID", "Barcode", "Product", "Category", 
                                           "Price", "Stock", "Value", "Margin%"};
        std::vector<int> widths = {6, 15, 25, 15, 10, 8, 12, 10};
        
        Utils::printTableHeader(headers, widths);
        
        double totalValue = 0.0;
        int totalProducts = 0;
        
        while (res->next()) {
            totalProducts++;
            double invValue = res->getDouble("inventory_value");
            totalValue += invValue;
            
            std::vector<std::string> row = {
                std::to_string(res->getInt("product_id")),
                res->getString("barcode"),
                res->getString("product_name"),
                res->getString("category_name"),
                Utils::formatCurrency(res->getDouble("price")),
                std::to_string(res->getInt("stock_quantity")),
                Utils::formatCurrency(invValue),
                Utils::formatPercentage(res->getDouble("profit_margin"))
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        std::cout << "Total Products: " << totalProducts << std::endl;
        std::cout << "Total Inventory Value: " << Utils::formatCurrency(totalValue) << std::endl;
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating inventory report" << std::endl;
        return false;
    }
}

bool ReportingModule::generateLowStockReport() {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT * FROM low_stock_products";
        
        auto res = db->executeQuery(query);
        
        if (!res) {
            return false;
        }
        
        std::cout << "\n========== LOW STOCK ALERT REPORT ==========" << std::endl;
        std::cout << "Generated: " << Utils::getCurrentDateTime() << std::endl;
        std::cout << "============================================" << std::endl;
        
        std::vector<std::string> headers = {"ID", "Barcode", "Product", "Category", 
                                           "Stock", "Reorder", "Supplier"};
        std::vector<int> widths = {6, 15, 25, 15, 8, 8, 20};
        
        Utils::printTableHeader(headers, widths);
        
        int count = 0;
        while (res->next()) {
            count++;
            std::vector<std::string> row = {
                std::to_string(res->getInt("product_id")),
                res->getString("barcode"),
                res->getString("product_name"),
                res->getString("category_name"),
                std::to_string(res->getInt("stock_quantity")),
                std::to_string(res->getInt("reorder_level")),
                res->getString("supplier")
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        
        if (count == 0) {
            std::cout << "? No low stock items found." << std::endl;
        } else {
            std::cout << "? Total Low Stock Items: " << count << std::endl;
        }
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating low stock report" << std::endl;
        return false;
    }
}

bool ReportingModule::generateEmployeePerformanceReport(const std::string& startDate,
                                                       const std::string& endDate) {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (!validateDateRange(startDate, endDate)) {
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT "
                          "u.user_id, "
                          "u.username, "
                          "u.full_name, "
                          "u.role, "
                          "COUNT(s.sale_id) as total_sales, "
                          "SUM(s.total_amount) as total_revenue, "
                          "AVG(s.total_amount) as avg_sale_value "
                          "FROM users u "
                          "LEFT JOIN sales s ON u.user_id = s.user_id "
                          "  AND DATE(s.created_at) BETWEEN ? AND ? "
                          "  AND s.sale_status = 'COMPLETED' "
                          "WHERE u.role IN ('Sales Associate', 'Store Manager', 'Admin', 'Superadmin') "
                          "GROUP BY u.user_id, u.username, u.full_name, u.role "
                          "ORDER BY total_revenue DESC";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, startDate);
        pstmt->setString(2, endDate);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        std::cout << "\n========== EMPLOYEE PERFORMANCE REPORT ==========" << std::endl;
        std::cout << "Period: " << startDate << " to " << endDate << std::endl;
        std::cout << "=================================================" << std::endl;
        
        std::vector<std::string> headers = {"ID", "Name", "Role", "Sales", "Revenue", "Avg Sale"};
        std::vector<int> widths = {6, 25, 18, 8, 12, 12};
        
        Utils::printTableHeader(headers, widths);
        
        while (res && res->next()) {
            std::vector<std::string> row = {
                std::to_string(res->getInt("user_id")),
                res->getString("full_name"),
                res->getString("role"),
                std::to_string(res->getInt("total_sales")),
                Utils::formatCurrency(res->getDouble("total_revenue")),
                Utils::formatCurrency(res->getDouble("avg_sale_value"))
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating employee performance report" << std::endl;
        return false;
    }
}

bool ReportingModule::generateDailySalesReport(const std::string& date) {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (!validateDateFormat(date)) {
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT "
                          "sale_number, "
                          "s.created_at, "
                          "u.full_name as cashier, "
                          "subtotal, "
                          "discount_amount, "
                          "tax_amount, "
                          "total_amount, "
                          "payment_method "
                          "FROM sales s "
                          "JOIN users u ON s.user_id = u.user_id "
                          "WHERE DATE(s.created_at) = ? "
                          "AND s.sale_status = 'COMPLETED' "
                          "ORDER BY s.created_at";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, date);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        std::cout << "\n========== DAILY SALES REPORT ==========" << std::endl;
        std::cout << "Date: " << date << std::endl;
        std::cout << "=========================================" << std::endl;
        
        std::vector<std::string> headers = {"Sale#", "Time", "Cashier", "Subtotal", 
                                           "Discount", "Tax", "Total", "Payment"};
        std::vector<int> widths = {18, 10, 20, 10, 10, 10, 10, 10};
        
        Utils::printTableHeader(headers, widths);
        
        double totalRevenue = 0.0;
        int totalSales = 0;
        
        while (res && res->next()) {
            totalSales++;
            double total = res->getDouble("total_amount");
            totalRevenue += total;
            
            std::string timestamp = res->getString("created_at");
            std::string time = timestamp.length() >= 19 ? timestamp.substr(11, 8) : timestamp;
            
            std::vector<std::string> row = {
                res->getString("sale_number"),
                time,
                res->getString("cashier"),
                Utils::formatCurrency(res->getDouble("subtotal")),
                Utils::formatCurrency(res->getDouble("discount_amount")),
                Utils::formatCurrency(res->getDouble("tax_amount")),
                Utils::formatCurrency(total),
                res->getString("payment_method")
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        std::cout << "Total Sales: " << totalSales << std::endl;
        std::cout << "Total Revenue: " << Utils::formatCurrency(totalRevenue) << std::endl;
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating daily sales report" << std::endl;
        return false;
    }
}

bool ReportingModule::generateMonthlySalesReport(int month, int year) {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (month < 1 || month > 12 || year < 2000 || year > 2100) {
            std::cerr << "Error: Invalid month or year" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT "
                          "DAY(created_at) as day, "
                          "COUNT(*) as total_sales, "
                          "SUM(total_amount) as daily_revenue "
                          "FROM sales "
                          "WHERE MONTH(created_at) = ? AND YEAR(created_at) = ? "
                          "AND sale_status = 'COMPLETED' "
                          "GROUP BY DAY(created_at) "
                          "ORDER BY DAY(created_at)";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setInt(1, month);
        pstmt->setInt(2, year);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        std::cout << "\n========== MONTHLY SALES REPORT ==========" << std::endl;
        std::cout << "Month: " << month << "/" << year << std::endl;
        std::cout << "==========================================" << std::endl;
        
        std::vector<std::string> headers = {"Day", "Sales Count", "Revenue"};
        std::vector<int> widths = {10, 15, 15};
        
        Utils::printTableHeader(headers, widths);
        
        double monthlyTotal = 0.0;
        int totalSalesCount = 0;
        
        while (res && res->next()) {
            int salesCount = res->getInt("total_sales");
            double revenue = res->getDouble("daily_revenue");
            
            totalSalesCount += salesCount;
            monthlyTotal += revenue;
            
            std::vector<std::string> row = {
                std::to_string(res->getInt("day")),
                std::to_string(salesCount),
                Utils::formatCurrency(revenue)
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        std::cout << "Total Sales: " << totalSalesCount << std::endl;
        std::cout << "Monthly Revenue: " << Utils::formatCurrency(monthlyTotal) << std::endl;
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating monthly sales report" << std::endl;
        return false;
    }
}

bool ReportingModule::generateProductPerformanceReport(const std::string& startDate,
                                                      const std::string& endDate) {
    try {
        if (!hasReportPermission()) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (!validateDateRange(startDate, endDate)) {
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT "
                          "p.product_id, "
                          "p.product_name, "
                          "c.category_name, "
                          "SUM(si.quantity) as total_sold, "
                          "SUM(si.total) as total_revenue "
                          "FROM sale_items si "
                          "JOIN sales s ON si.sale_id = s.sale_id "
                          "JOIN products p ON si.product_id = p.product_id "
                          "LEFT JOIN categories c ON p.category_id = c.category_id "
                          "WHERE DATE(s.created_at) BETWEEN ? AND ? "
                          "AND s.sale_status = 'COMPLETED' "
                          "GROUP BY p.product_id, p.product_name, c.category_name "
                          "ORDER BY total_revenue DESC "
                          "LIMIT 50";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, startDate);
        pstmt->setString(2, endDate);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        std::cout << "\n========== PRODUCT PERFORMANCE REPORT ==========" << std::endl;
        std::cout << "Period: " << startDate << " to " << endDate << std::endl;
        std::cout << "================================================" << std::endl;
        
        std::vector<std::string> headers = {"Rank", "Product", "Category", "Units Sold", "Revenue"};
        std::vector<int> widths = {6, 30, 15, 12, 15};
        
        Utils::printTableHeader(headers, widths);
        
        int rank = 0;
        while (res && res->next()) {
            rank++;
            std::vector<std::string> row = {
                std::to_string(rank),
                res->getString("product_name"),
                res->getString("category_name"),
                std::to_string(res->getInt("total_sold")),
                Utils::formatCurrency(res->getDouble("total_revenue"))
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        
        if (rank == 0) {
            std::cout << "No sales found for this period." << std::endl;
        }
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error generating product performance report" << std::endl;
        return false;
    }
}

bool ReportingModule::exportToCSV(const std::string& query, const std::string& filename) {
    try {
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        auto res = db->executeQuery(query);
        
        if (!res) {
            std::cerr << "Error: Query execution failed" << std::endl;
            return false;
        }
        
        std::ofstream file(filename);
        if (!file.is_open()) {
            std::cerr << "Error: Cannot create file: " << filename << std::endl;
            return false;
        }
        
        // Write headers
        sql::ResultSetMetaData* metaData = res->getMetaData();
        int columnCount = metaData->getColumnCount();
        
        for (int i = 1; i <= columnCount; ++i) {
            file << metaData->getColumnName(i);
            if (i < columnCount) file << ",";
        }
        file << "\n";
        
        // Write data
        while (res->next()) {
            for (int i = 1; i <= columnCount; ++i) {
                file << res->getString(i);
                if (i < columnCount) file << ",";
            }
            file << "\n";
        }
        
        file.close();
        
        std::cout << "Report exported to: " << filename << std::endl;
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (const std::exception& e) {
        std::cerr << "Error exporting to CSV: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error exporting to CSV" << std::endl;
        return false;
    }
}

bool ReportingModule::exportToText(const std::string& content, const std::string& filename) {
    try {
        std::ofstream file(filename);
        if (!file.is_open()) {
            std::cerr << "Error: Cannot create file: " << filename << std::endl;
            return false;
        }
        
        file << content;
        file.close();
        
        std::cout << "Report exported to: " << filename << std::endl;
        return true;
        
    } catch (const std::exception& e) {
        std::cerr << "Error exporting to text: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error exporting to text" << std::endl;
        return false;
    }
}

void ReportingModule::displayReport(const std::string& title,
                                   std::unique_ptr<sql::ResultSet> resultSet) {
    try {
        if (!resultSet) {
            std::cout << "No data to display." << std::endl;
            return;
        }
        
        sql::ResultSetMetaData* metaData = resultSet->getMetaData();
        int columnCount = metaData->getColumnCount();
        
        // Print column headers
        std::cout << "\n";
        for (int i = 1; i <= columnCount; ++i) {
            std::cout << std::left << std::setw(20) << metaData->getColumnName(i);
        }
        std::cout << std::endl;
        std::cout << std::string(columnCount * 20, '-') << std::endl;
        
        // Print data with proper formatting
        std::cout << std::fixed << std::setprecision(2);
        
        while (resultSet->next()) {
            for (int i = 1; i <= columnCount; ++i) {
                int colType = metaData->getColumnType(i);
                
                // Check if column is numeric (DECIMAL, DOUBLE, FLOAT)
                if (colType == sql::DataType::DECIMAL || 
                    colType == sql::DataType::DOUBLE || 
                    colType == sql::DataType::REAL) {
                    // Format numbers to 2 decimal places
                    double value = resultSet->getDouble(i);
                    std::cout << std::left << std::setw(20) << value;
                } else if (colType == sql::DataType::INTEGER || 
                           colType == sql::DataType::BIGINT ||
                           colType == sql::DataType::TINYINT ||
                           colType == sql::DataType::SMALLINT) {
                    // Integer types - no decimal
                    std::cout << std::left << std::setw(20) << resultSet->getInt(i);
                } else {
                    // String types
                    std::cout << std::left << std::setw(20) << resultSet->getString(i);
                }
            }
            std::cout << std::endl;
        }
        
        std::cout << std::endl;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error displaying report: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error displaying report" << std::endl;
    }
}

bool ReportingModule::hasReportPermission() const {
    try {
        if (!currentUser) {
            return false;
        }
        
        return currentUser->hasPermission("view_reports");
    } catch (...) {
        return false;
    }
}
