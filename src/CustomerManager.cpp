#include "CustomerManager.h"
#include "Utils.h"
#include <iostream>
#include <iomanip>
#include <sstream>
#include <algorithm>

void Customer::display() const {
    UI::printHeader("CUSTOMER DETAILS", 60);
    
    UI::printCentered("Customer ID: " + std::to_string(customerId), UI::COLOR_BRIGHT_CYAN);
    UI::printCentered("Name: " + name, UI::COLOR_BRIGHT_WHITE);
    UI::printCentered("Email: " + email, UI::COLOR_BRIGHT_WHITE);
    UI::printCentered("Phone: " + phone, UI::COLOR_BRIGHT_WHITE);
    
    std::string segmentDisplay = "Segment: " + getSegmentString();
    std::string segmentColor = UI::COLOR_WHITE;
    
    if (segment == CustomerSegment::VIP) {
        segmentDisplay += " [VIP] (TOP CUSTOMER!)";
        segmentColor = UI::COLOR_BRIGHT_MAGENTA + UI::COLOR_BOLD;
    } else if (segment == CustomerSegment::PREMIUM) {
        segmentDisplay += " [PREMIUM] (HIGH VALUE)";
        segmentColor = UI::COLOR_BRIGHT_CYAN;
    } else if (segment == CustomerSegment::AT_RISK) {
        segmentDisplay += " [!] (NEEDS ATTENTION)";
        segmentColor = UI::COLOR_BRIGHT_RED;
    }
    UI::printCentered(segmentDisplay, segmentColor);
    
    std::ostringstream oss;
    oss << "Total Purchases: $" << std::fixed << std::setprecision(2) << totalPurchases;
    UI::printCentered(oss.str(), UI::COLOR_BRIGHT_GREEN);
    
    UI::printCentered("Loyalty Points: " + std::to_string(loyaltyPoints) + " points", UI::COLOR_BRIGHT_YELLOW);
    UI::printCentered("Last Purchase: " + (lastPurchaseDate.empty() ? "Never" : lastPurchaseDate), UI::COLOR_BRIGHT_WHITE);
    
    if (!remarks.empty()) {
        std::cout << "\n";
        UI::printInfo("Remarks: " + remarks);
    }
    
    std::cout << "\n";
}

CustomerManager::CustomerManager(User* user) : currentUser(user) {
    db = Database::getInstance();
}

CustomerManager::~CustomerManager() {
    // No dynamic allocation
}

CustomerSegment CustomerManager::determineSegment(double totalPurchases, int daysSinceLastPurchase) {
    // Check if at-risk first
    if (totalPurchases >= PREMIUM_THRESHOLD && daysSinceLastPurchase > AT_RISK_DAYS) {
        return CustomerSegment::AT_RISK;
    }
    
    // Determine by spending
    if (totalPurchases >= VIP_THRESHOLD) {
        return CustomerSegment::VIP;
    } else if (totalPurchases >= PREMIUM_THRESHOLD) {
        return CustomerSegment::PREMIUM;
    } else if (totalPurchases >= REGULAR_THRESHOLD) {
        return CustomerSegment::REGULAR;
    } else {
        return CustomerSegment::NEW;
    }
}

std::string CustomerManager::generateAutoRemark(const Customer& customer) {
    std::ostringstream remark;
    
    switch(customer.segment) {
        case CustomerSegment::VIP:
            remark << "[VIP] VIP Customer - Lifetime value: $" 
                   << std::fixed << std::setprecision(2) << customer.totalPurchases
                   << " | Priority service | Personal shopping recommended";
            break;
            
        case CustomerSegment::PREMIUM:
            remark << "[PREMIUM] Premium Customer - Spent: $" 
                   << std::fixed << std::setprecision(2) << customer.totalPurchases
                   << " | Exclusive previews | Consider VIP upgrade";
            break;
            
        case CustomerSegment::REGULAR:
            remark << "Regular Customer - Spent: $" 
                   << std::fixed << std::setprecision(2) << customer.totalPurchases
                   << " | Loyalty program member";
            break;
            
        case CustomerSegment::AT_RISK:
            remark << "[!] At-Risk Customer - Was " 
                   << (customer.totalPurchases >= VIP_THRESHOLD ? "VIP" : "Premium")
                   << " | No purchase in 90+ days | Send win-back offer";
            break;
            
        case CustomerSegment::NEW:
            remark << "New Customer - Welcome! | Encourage 2nd purchase with 10% coupon";
            break;
    }
    
    return remark.str();
}

void CustomerManager::logActivity(const std::string& activityType, const std::string& description) {
    try {
        std::string query = 
            "INSERT INTO activity_logs (user_id, activity_type, description) "
            "VALUES (?, ?, ?)";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, currentUser->getUserId());
        stmt->setString(2, activityType);
        stmt->setString(3, description);
        stmt->executeUpdate();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error logging activity: " << e.what() << std::endl;
    }
}

bool CustomerManager::createCustomer(const std::string& name, const std::string& email,
                                     const std::string& phone, const std::string& remarks) {
    try {
        // Validate input
        if (name.empty() || email.empty()) {
            UI::printError("Error: Name and email are required!");
            return false;
        }
        
        if (!Utils::isValidEmail(email)) {
            UI::printError("Error: Invalid email format!");
            return false;
        }
        
        // Check if email already exists
        std::string checkQuery = "SELECT customer_id FROM customers WHERE email = ?";
        auto checkStmt = db->prepareStatement(checkQuery);
        checkStmt->setString(1, email);
        auto result = checkStmt->executeQuery();
        
        if (result->next()) {
            UI::printError("Error: Customer with this email already exists!");
            return false;
        }
        
        // New customers start with "New" segment
        std::string autoRemark = "New Customer - Welcome! | First purchase bonus eligible";
        std::string finalRemark = remarks.empty() ? autoRemark : remarks + " | " + autoRemark;
        
        std::string query = 
            "INSERT INTO customers (name, email, phone, customer_segment, remarks) "
            "VALUES (?, ?, ?, 'New', ?)";
        
        auto stmt = db->prepareStatement(query);
        stmt->setString(1, Utils::sanitizeInput(name));
        stmt->setString(2, Utils::sanitizeInput(email));
        stmt->setString(3, Utils::sanitizeInput(phone));
        stmt->setString(4, finalRemark);
        
        stmt->executeUpdate();
        
        std::cout << "\n"; UI::printSuccess("Customer created successfully!");
        std::cout << "Segment: New Customer" << std::endl;
        std::cout << "Note: Segment will auto-update after purchases" << std::endl;
        
        logActivity("CREATE_CUSTOMER", "Created customer: " + name + " (" + email + ")");
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "[X] Database error: " << e.what() << std::endl;
        return false;
    } catch (std::exception& e) {
        std::cerr << "[X] Error: " << e.what() << std::endl;
        return false;
    }
}

bool CustomerManager::updateCustomer(int customerId, const std::string& name,
                                     const std::string& email, const std::string& phone,
                                     const std::string& remarks) {
    try {
        if (!Utils::isValidEmail(email)) {
            UI::printError("Error: Invalid email format!");
            return false;
        }
        
        std::string query = 
            "UPDATE customers SET name = ?, email = ?, phone = ?, remarks = ? "
            "WHERE customer_id = ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setString(1, Utils::sanitizeInput(name));
        stmt->setString(2, Utils::sanitizeInput(email));
        stmt->setString(3, Utils::sanitizeInput(phone));
        stmt->setString(4, remarks);
        stmt->setInt(5, customerId);
        
        int affected = stmt->executeUpdate();
        
        if (affected > 0) {
            UI::printSuccess("Customer updated successfully!");
            logActivity("UPDATE_CUSTOMER", "Updated customer ID: " + std::to_string(customerId));
            return true;
        } else {
            UI::printError("Customer not found!");
            return false;
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "[X] Database error: " << e.what() << std::endl;
        return false;
    }
}

bool CustomerManager::setCustomerSegment(int customerId, CustomerSegment segment,
                                         const std::string& reason) {
    try {
        // Get current customer data
        auto customer = getCustomer(customerId);
        if (!customer) {
            UI::printError("Customer not found!");
            return false;
        }
        
        std::string segmentStr;
        switch(segment) {
            case CustomerSegment::VIP: segmentStr = "VIP"; break;
            case CustomerSegment::PREMIUM: segmentStr = "Premium"; break;
            case CustomerSegment::REGULAR: segmentStr = "Regular"; break;
            case CustomerSegment::AT_RISK: segmentStr = "At-Risk"; break;
            default: segmentStr = "New"; break;
        }
        
        // Update segment with reason in remarks
        std::string newRemark = reason + " | Manual override by " + currentUser->getFullName();
        if (!customer->remarks.empty()) {
            newRemark = customer->remarks + " | " + newRemark;
        }
        
        std::string query = 
            "UPDATE customers SET customer_segment = ?, remarks = ? "
            "WHERE customer_id = ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setString(1, segmentStr);
        stmt->setString(2, newRemark);
        stmt->setInt(3, customerId);
        
        stmt->executeUpdate();
        
        std::cout << "\n[OK] Customer segment updated to: " << segmentStr << std::endl;
        std::cout << "Reason: " << reason << std::endl;
        
        logActivity("UPDATE_SEGMENT", 
                   "Changed customer " + std::to_string(customerId) + 
                   " to " + segmentStr + " - " + reason);
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "[X] Database error: " << e.what() << std::endl;
        return false;
    }
}

bool CustomerManager::addCustomerRemark(int customerId, const std::string& remark) {
    try {
        auto customer = getCustomer(customerId);
        if (!customer) {
            return false;
        }
        
        std::string newRemark = customer->remarks;
        if (!newRemark.empty()) {
            newRemark += " | ";
        }
        newRemark += Utils::formatDateTime(std::chrono::system_clock::now()) + ": " + remark;
        
        std::string query = "UPDATE customers SET remarks = ? WHERE customer_id = ?";
        auto stmt = db->prepareStatement(query);
        stmt->setString(1, newRemark);
        stmt->setInt(2, customerId);
        
        stmt->executeUpdate();
        
        UI::printSuccess("Remark added successfully!");
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "[X] Error: " << e.what() << std::endl;
        return false;
    }
}

std::unique_ptr<Customer> CustomerManager::getCustomer(int customerId) {
    try {
        std::string query = 
            "SELECT c.customer_id, c.name, c.email, c.phone, c.customer_segment, "
            "       COALESCE(c.total_purchases, 0) as total_purchases, "
            "       COALESCE(c.loyalty_points, 0) as loyalty_points, "
            "       c.last_purchase_date, c.remarks, c.created_at "
            "FROM customers c "
            "WHERE c.customer_id = ?";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, customerId);
        auto result = stmt->executeQuery();
        
        if (result->next()) {
            auto customer = std::make_unique<Customer>();
            customer->customerId = result->getInt("customer_id");
            customer->name = result->getString("name");
            customer->email = result->getString("email");
            customer->phone = result->isNull("phone") ? "" : result->getString("phone");
            customer->segment = Customer::stringToSegment(result->getString("customer_segment"));
            customer->totalPurchases = result->getDouble("total_purchases");
            customer->loyaltyPoints = result->getInt("loyalty_points");
            customer->lastPurchaseDate = result->isNull("last_purchase_date") ? "" 
                                        : result->getString("last_purchase_date");
            customer->remarks = result->isNull("remarks") ? "" : result->getString("remarks");
            customer->createdAt = result->getString("created_at");
            
            return customer;
        }
        
        return nullptr;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error retrieving customer: " << e.what() << std::endl;
        return nullptr;
    }
}

std::vector<Customer> CustomerManager::searchCustomers(const std::string& searchTerm) {
    std::vector<Customer> customers;
    
    try {
        std::string query = 
            "SELECT customer_id, name, email, phone, customer_segment, "
            "       COALESCE(total_purchases, 0) as total_purchases, "
            "       COALESCE(loyalty_points, 0) as loyalty_points, "
            "       last_purchase_date, remarks "
            "FROM customers "
            "WHERE name LIKE ? OR email LIKE ? OR phone LIKE ? "
            "ORDER BY customer_id ASC";
        
        auto stmt = db->prepareStatement(query);
        std::string searchPattern = "%" + searchTerm + "%";
        stmt->setString(1, searchPattern);
        stmt->setString(2, searchPattern);
        stmt->setString(3, searchPattern);
        
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            Customer customer;
            customer.customerId = result->getInt("customer_id");
            customer.name = result->getString("name");
            customer.email = result->getString("email");
            customer.phone = result->isNull("phone") ? "" : result->getString("phone");
            customer.segment = Customer::stringToSegment(result->getString("customer_segment"));
            customer.totalPurchases = result->getDouble("total_purchases");
            customer.loyaltyPoints = result->getInt("loyalty_points");
            customer.lastPurchaseDate = result->isNull("last_purchase_date") ? "" 
                                        : result->getString("last_purchase_date");
            customer.remarks = result->isNull("remarks") ? "" : result->getString("remarks");
            
            customers.push_back(customer);
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error searching customers: " << e.what() << std::endl;
    }
    
    return customers;
}

std::vector<Customer> CustomerManager::getCustomersBySegment(CustomerSegment segment) {
    std::vector<Customer> customers;
    
    try {
        Customer temp;
        temp.segment = segment;
        std::string segmentStr = temp.getSegmentString();
        
        std::string query = 
            "SELECT customer_id, name, email, phone, customer_segment, "
            "       COALESCE(total_purchases, 0) as total_purchases, "
            "       COALESCE(loyalty_points, 0) as loyalty_points, "
            "       last_purchase_date, remarks "
            "FROM customers "
            "WHERE customer_segment = ? "
            "ORDER BY customer_id ASC";
        
        auto stmt = db->prepareStatement(query);
        stmt->setString(1, segmentStr);
        auto result = stmt->executeQuery();
        
        while (result->next()) {
            Customer customer;
            customer.customerId = result->getInt("customer_id");
            customer.name = result->getString("name");
            customer.email = result->getString("email");
            customer.phone = result->isNull("phone") ? "" : result->getString("phone");
            customer.segment = Customer::stringToSegment(result->getString("customer_segment"));
            customer.totalPurchases = result->getDouble("total_purchases");
            customer.loyaltyPoints = result->getInt("loyalty_points");
            customer.lastPurchaseDate = result->isNull("last_purchase_date") ? "" 
                                        : result->getString("last_purchase_date");
            customer.remarks = result->isNull("remarks") ? "" : result->getString("remarks");
            
            customers.push_back(customer);
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting customers by segment: " << e.what() << std::endl;
    }
    
    return customers;
}

std::vector<Customer> CustomerManager::getAllCustomers() {
    std::vector<Customer> customers;
    
    try {
        std::string query = 
            "SELECT customer_id, name, email, phone, customer_segment, "
            "       COALESCE(total_purchases, 0) as total_purchases, "
            "       COALESCE(loyalty_points, 0) as loyalty_points, "
            "       last_purchase_date, remarks "
            "FROM customers "
            "ORDER BY customer_id ASC";
        
        auto result = db->executeQuery(query);
        
        while (result->next()) {
            Customer customer;
            customer.customerId = result->getInt("customer_id");
            customer.name = result->getString("name");
            customer.email = result->getString("email");
            customer.phone = result->isNull("phone") ? "" : result->getString("phone");
            customer.segment = Customer::stringToSegment(result->getString("customer_segment"));
            customer.totalPurchases = result->getDouble("total_purchases");
            customer.loyaltyPoints = result->getInt("loyalty_points");
            customer.lastPurchaseDate = result->isNull("last_purchase_date") ? "" 
                                        : result->getString("last_purchase_date");
            customer.remarks = result->isNull("remarks") ? "" : result->getString("remarks");
            
            customers.push_back(customer);
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting all customers: " << e.what() << std::endl;
    }
    
    return customers;
}

int CustomerManager::autoUpdateAllSegments() {
    int updatedCount = 0;
    
    try {
        std::cout << "\n[*] Auto-updating all customer segments..." << std::endl;
        
        // Get all customers with their purchase data
        std::string query = 
            "SELECT c.customer_id, c.name, "
            "       COALESCE(c.total_purchases, 0) as total_purchases, "
            "       COALESCE(DATEDIFF(NOW(), c.last_purchase_date), 999) as days_since_purchase, "
            "       c.customer_segment, c.remarks "
            "FROM customers c";
        
        auto result = db->executeQuery(query);
        
        while (result->next()) {
            int customerId = result->getInt("customer_id");
            std::string name = result->getString("name");
            double totalPurchases = result->getDouble("total_purchases");
            int daysSince = result->getInt("days_since_purchase");
            std::string currentSegment = result->getString("customer_segment");
            std::string currentRemarks = result->isNull("remarks") ? "" : result->getString("remarks");
            
            // Determine new segment
            CustomerSegment newSegment = determineSegment(totalPurchases, daysSince);
            Customer tempCustomer;
            tempCustomer.segment = newSegment;
            tempCustomer.totalPurchases = totalPurchases;
            std::string newSegmentStr = tempCustomer.getSegmentString();
            
            // Update if changed
            if (currentSegment != newSegmentStr) {
                std::string autoRemark = generateAutoRemark(tempCustomer);
                std::string updateRemark = currentRemarks;
                if (!updateRemark.empty()) {
                    updateRemark += " | ";
                }
                updateRemark += Utils::formatDateTime(std::chrono::system_clock::now()) + 
                               ": Auto-updated from " + currentSegment + " to " + newSegmentStr;
                
                std::string updateQuery = 
                    "UPDATE customers SET customer_segment = ?, remarks = ? WHERE customer_id = ?";
                auto updateStmt = db->prepareStatement(updateQuery);
                updateStmt->setString(1, newSegmentStr);
                updateStmt->setString(2, autoRemark);
                updateStmt->setInt(3, customerId);
                updateStmt->executeUpdate();
                
                std::cout << "[OK] Updated: " << name << " -> " << newSegmentStr << std::endl;
                updatedCount++;
            }
        }
        
        std::cout << "\n"; UI::printSuccess("Auto-update complete! " + std::to_string(updatedCount) + " customers updated.");
        
        logActivity("AUTO_UPDATE_SEGMENTS", 
                   "Auto-updated " + std::to_string(updatedCount) + " customer segments");
        
        return updatedCount;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error auto-updating segments: " << e.what() << std::endl;
        return updatedCount;
    }
}

bool CustomerManager::autoUpdateCustomerSegment(int customerId) {
    try {
        auto customer = getCustomer(customerId);
        if (!customer) {
            return false;
        }
        
        // Calculate days since last purchase
        int daysSince = 999; // Default if no purchases
        if (!customer->lastPurchaseDate.empty()) {
            // Calculate days (simplified - would need proper date calculation)
            daysSince = 0; // Assume recent if they have purchases
        }
        
        // Determine new segment
        CustomerSegment newSegment = determineSegment(customer->totalPurchases, daysSince);
        
        // Update if changed
        if (newSegment != customer->segment) {
            customer->segment = newSegment;
            std::string newSegmentStr = customer->getSegmentString();
            std::string autoRemark = generateAutoRemark(*customer);
            
            std::string query = 
                "UPDATE customers SET customer_segment = ?, remarks = ? WHERE customer_id = ?";
            auto stmt = db->prepareStatement(query);
            stmt->setString(1, newSegmentStr);
            stmt->setString(2, autoRemark);
            stmt->setInt(3, customerId);
            stmt->executeUpdate();
            
            std::cout << "[*] Auto-updated customer segment to: " << newSegmentStr << std::endl;
            return true;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error auto-updating customer: " << e.what() << std::endl;
        return false;
    }
}

std::vector<Customer> CustomerManager::getCustomersNeedingAttention() {
    std::vector<Customer> customers;
    
    try {
        // Get At-Risk customers and New customers with no 2nd purchase
        std::string query = 
            "SELECT customer_id, name, email, phone, customer_segment, "
            "       COALESCE(total_purchases, 0) as total_purchases, "
            "       COALESCE(loyalty_points, 0) as loyalty_points, "
            "       last_purchase_date, remarks "
            "FROM customers "
            "WHERE customer_segment IN ('At-Risk') "
            "   OR (customer_segment = 'New' AND "
            "       DATEDIFF(NOW(), created_at) > 7 AND "
            "       (SELECT COUNT(*) FROM sales WHERE customer_id = customers.customer_id) < 2) "
            "ORDER BY customer_segment DESC, total_purchases DESC";
        
        auto result = db->executeQuery(query);
        
        while (result->next()) {
            Customer customer;
            customer.customerId = result->getInt("customer_id");
            customer.name = result->getString("name");
            customer.email = result->getString("email");
            customer.phone = result->isNull("phone") ? "" : result->getString("phone");
            customer.segment = Customer::stringToSegment(result->getString("customer_segment"));
            customer.totalPurchases = result->getDouble("total_purchases");
            customer.loyaltyPoints = result->getInt("loyalty_points");
            customer.lastPurchaseDate = result->isNull("last_purchase_date") ? "" 
                                        : result->getString("last_purchase_date");
            customer.remarks = result->isNull("remarks") ? "" : result->getString("remarks");
            
            customers.push_back(customer);
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error getting customers needing attention: " << e.what() << std::endl;
    }
    
    return customers;
}

void CustomerManager::displaySegmentStatistics() {
    try {
        UI::printHeader("CUSTOMER SEGMENT STATISTICS", 60);
        
        std::string query = 
            "SELECT customer_segment, "
            "       COUNT(*) as customer_count, "
            "       SUM(COALESCE(total_purchases, 0)) as total_revenue, "
            "       AVG(COALESCE(total_purchases, 0)) as avg_per_customer "
            "FROM customers "
            "GROUP BY customer_segment "
            "ORDER BY total_revenue DESC";
        
        auto result = db->executeQuery(query);
        
        double grandTotal = 0.0;
        int grandCount = 0;
        
        while (result->next()) {
            std::string segment = result->getString("customer_segment");
            int count = result->getInt("customer_count");
            double revenue = result->getDouble("total_revenue");
            double avg = result->getDouble("avg_per_customer");
            
            std::string icon;
            if (segment == "VIP") icon = "[VIP]";
            else if (segment == "Premium") icon = "[PREM]";
            else if (segment == "At-Risk") icon = "[!]";
            else icon = "  ";
            
            std::cout << "\n" << icon << " " << segment << " Segment:" << std::endl;
            std::cout << "   Customers: " << count << std::endl;
            std::cout << "   Total Revenue: $" << std::fixed << std::setprecision(2) << revenue << std::endl;
            std::cout << "   Avg per Customer: $" << std::fixed << std::setprecision(2) << avg << std::endl;
            
            grandTotal += revenue;
            grandCount += count;
        }
        
        std::cout << "\n" << std::string(50, '=') << std::endl;
        std::cout << "TOTAL: " << grandCount << " customers | $" 
                  << std::fixed << std::setprecision(2) << grandTotal << " revenue" << std::endl;
        std::cout << std::string(50, '=') << "\n" << std::endl;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error displaying statistics: " << e.what() << std::endl;
    }
}

void CustomerManager::displayCustomers(const std::vector<Customer>& customers) {
    if (customers.empty()) {
        UI::printWarning("No customers found.");
        return;
    }
    
    // Center the table
    std::string pad = "";  // Left-aligned for wide tables
    
    std::cout << "\n" << UI::COLOR_BRIGHT_CYAN << std::string(140, '=') << UI::COLOR_RESET << std::endl;
    std::cout << UI::COLOR_BRIGHT_YELLOW << std::left 
              << std::setw(5) << "ID"
              << std::setw(25) << "Name"
              << std::setw(30) << "Email"
              << std::setw(15) << "Segment"
              << std::setw(15) << "Total Spent"
              << std::setw(15) << "Points"
              << std::setw(15) << "Last Purchase" << UI::COLOR_RESET << std::endl;
    std::cout << UI::COLOR_BRIGHT_CYAN << std::string(140, '=') << UI::COLOR_RESET << std::endl;
    
    for (const auto& customer : customers) {
        std::string icon;
        std::string color = UI::COLOR_WHITE;
        if (customer.segment == CustomerSegment::VIP) {
            icon = "[VIP] ";
            color = UI::COLOR_BRIGHT_MAGENTA;
        }
        else if (customer.segment == CustomerSegment::PREMIUM) {
            icon = "[PREM] ";
            color = UI::COLOR_BRIGHT_CYAN;
        }
        else if (customer.segment == CustomerSegment::AT_RISK) {
            icon = "[!] ";
            color = UI::COLOR_BRIGHT_RED;
        }
        else icon = "   ";
        
        std::cout << color << std::left
                  << std::setw(5) << customer.customerId
                  << std::setw(25) << customer.name.substr(0, 24)
                  << std::setw(30) << customer.email.substr(0, 29)
                  << std::setw(15) << (icon + customer.getSegmentString())
                  << "$" << std::fixed << std::setprecision(2) << std::setw(14) << customer.totalPurchases
                  << std::setw(15) << (std::to_string(customer.loyaltyPoints) + " pts")
                  << std::setw(15) << (customer.lastPurchaseDate.empty() ? "Never" : customer.lastPurchaseDate.substr(0, 10))
                  << UI::COLOR_RESET << std::endl;
    }
    
    std::cout << UI::COLOR_BRIGHT_CYAN << std::string(140, '=') << UI::COLOR_RESET << std::endl;
    UI::printSuccess("Total: " + std::to_string(customers.size()) + " customers");
}

void CustomerManager::viewCustomerPurchaseHistory(int customerId) {
    try {
        auto customer = getCustomer(customerId);
        if (!customer) {
            UI::printError("Customer not found!");
            return;
        }
        
        customer->display();
        
        UI::printSectionHeader("Purchase History", UI::ICON_CLIPBOARD);
        
        std::string query = 
            "SELECT s.sale_number, s.total_amount, s.created_at, "
            "       COUNT(si.item_id) as item_count "
            "FROM sales s "
            "LEFT JOIN sale_items si ON s.sale_id = si.sale_id "
            "WHERE s.customer_id = ? AND s.sale_status = 'COMPLETED' "
            "GROUP BY s.sale_id "
            "ORDER BY s.created_at DESC "
            "LIMIT 10";
        
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, customerId);
        auto result = stmt->executeQuery();
        
        int count = 0;
        while (result->next()) {
            std::cout << result->getString("created_at").substr(0, 19) << " | "
                      << result->getString("sale_number") << " | "
                      << result->getInt("item_count") << " items | $"
                      << std::fixed << std::setprecision(2) << result->getDouble("total_amount")
                      << std::endl;
            count++;
        }
        
        if (count == 0) {
            UI::printWarning("No purchases yet.");
        } else {
            std::cout << "\nShowing last " << count << " purchases." << std::endl;
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error viewing purchase history: " << e.what() << std::endl;
    }
}

bool CustomerManager::deleteCustomer(int customerId) {
    try {
        // Check if customer has purchases
        std::string checkQuery = "SELECT COUNT(*) as sale_count FROM sales WHERE customer_id = ?";
        auto checkStmt = db->prepareStatement(checkQuery);
        checkStmt->setInt(1, customerId);
        auto result = checkStmt->executeQuery();
        
        if (result->next() && result->getInt("sale_count") > 0) {
            UI::printError("Cannot delete customer with purchase history!");
            std::cerr << "[*] Tip: You can mark them as inactive instead." << std::endl;
            return false;
        }
        
        std::string query = "DELETE FROM customers WHERE customer_id = ?";
        auto stmt = db->prepareStatement(query);
        stmt->setInt(1, customerId);
        
        int affected = stmt->executeUpdate();
        
        if (affected > 0) {
            UI::printSuccess("Customer deleted successfully!");
            logActivity("DELETE_CUSTOMER", "Deleted customer ID: " + std::to_string(customerId));
            return true;
        } else {
            UI::printError("Customer not found!");
            return false;
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "[X] Database error: " << e.what() << std::endl;
        return false;
    }
}

// NEW: Display loyalty points history
void CustomerManager::displayLoyaltyPointsHistory(int customerId) {
    try {
        Database* db = Database::getInstance();
        if (!db) {
            std::cerr << "Database connection not available" << std::endl;
            return;
        }
        
        // Get customer info first
        auto customer = getCustomer(customerId);
        if (!customer) {
            std::cout << "Customer not found!" << std::endl;
            return;
        }
        
        UI::printHeader("LOYALTY POINTS HISTORY", 60);
        std::cout << "Customer: " << customer->name << std::endl;
        std::cout << "Email: " << customer->email << std::endl;
        std::cout << "Current Total Points: " << customer->loyaltyPoints << " pts" << std::endl;
        std::cout << UI::COLOR_BRIGHT_CYAN << std::string(40, '=') << UI::COLOR_RESET << "\n" << std::endl;
        
        // Query loyalty points history
        std::string query = 
            "SELECT lp.point_id, lp.points, lp.transaction_type, lp.sale_id, "
            "       s.sale_number, lp.notes, lp.created_at "
            "FROM loyalty_points lp "
            "LEFT JOIN sales s ON lp.sale_id = s.sale_id "
            "WHERE lp.customer_id = ? "
            "ORDER BY lp.created_at DESC "
            "LIMIT 50";
        
        auto stmt = db->prepareStatement(query);
        if (!stmt) {
            std::cerr << "Failed to prepare statement" << std::endl;
            return;
        }
        
        stmt->setInt(1, customerId);
        auto result = stmt->executeQuery();
        
        if (!result) {
            UI::printWarning("No loyalty points history found.");
            return;
        }
        
        int totalEarned = 0;
        int totalRedeemed = 0;
        int count = 0;
        
        std::cout << std::left << std::setw(12) << "Date"
                  << std::setw(10) << "Type"
                  << std::setw(10) << "Points"
                  << std::setw(20) << "Sale Number"
                  << "Notes" << std::endl;
        std::cout << UI::COLOR_CYAN << std::string(80, '-') << UI::COLOR_RESET << std::endl;
        
        while (result->next()) {
            count++;
            std::string date = result->getString("created_at").substr(0, 10);
            std::string type = result->getString("transaction_type");
            int points = result->getInt("points");
            std::string saleNum = result->isNull("sale_number") ? "N/A" : result->getString("sale_number");
            std::string notes = result->isNull("notes") ? "" : result->getString("notes");
            
            // Track totals
            if (type == "EARNED") {
                totalEarned += points;
            } else if (type == "REDEEMED") {
                totalRedeemed += points;
            }
            
            // Format type display
            std::string typeDisplay;
            if (type == "EARNED") typeDisplay = "[+] EARNED";
            else if (type == "REDEEMED") typeDisplay = "[-] REDEEMED";
            else if (type == "EXPIRED") typeDisplay = "[X] EXPIRED";
            else if (type == "ADJUSTED") typeDisplay = "[*] ADJUSTED";
            else typeDisplay = type;
            
            std::cout << std::left << std::setw(12) << date
                      << std::setw(10) << typeDisplay
                      << std::right << std::setw(8) << points << "  "
                      << std::left << std::setw(20) << saleNum
                      << notes << std::endl;
        }
        
        if (count == 0) {
            UI::printWarning("No transactions yet. Make a purchase to earn points!");
        } else {
            std::cout << UI::COLOR_CYAN << std::string(80, '-') << UI::COLOR_RESET << std::endl;
            UI::printSectionTitle("=== SUMMARY ===");
            std::cout << "Total Transactions: " << count << std::endl;
            std::cout << "Total Earned: " << totalEarned << " points [+]" << std::endl;
            if (totalRedeemed > 0) {
                std::cout << "Total Redeemed: " << totalRedeemed << " points [-]" << std::endl;
            }
            std::cout << "Current Balance: " << customer->loyaltyPoints << " pts" << std::endl;
            
            if (count >= 50) {
                std::cout << "\n(Showing last 50 transactions)" << std::endl;
            }
        }
        
        std::cout << UI::COLOR_BRIGHT_CYAN << std::string(40, '=') << UI::COLOR_RESET << "\n" << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error displaying loyalty points history: " << e.what() << std::endl;
    }
}
