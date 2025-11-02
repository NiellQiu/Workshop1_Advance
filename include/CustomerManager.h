#ifndef CUSTOMER_MANAGER_H
#define CUSTOMER_MANAGER_H

#include "Database.h"
#include "User.h"
#include <string>
#include <vector>
#include <memory>

/**
 * Customer Management Module
 * Handles customer CRUD, automatic segmentation, and remarks
 */

enum class CustomerSegment {
    NEW,
    REGULAR,
    PREMIUM,
    VIP,
    AT_RISK
};

struct Customer {
    int customerId;
    std::string name;
    std::string email;
    std::string phone;
    CustomerSegment segment;
    double totalPurchases;
    int loyaltyPoints;
    std::string lastPurchaseDate;
    std::string remarks;
    std::string createdAt;
    
    Customer() : customerId(0), segment(CustomerSegment::NEW), totalPurchases(0.0), loyaltyPoints(0) {}
    
    // Getters
    int getCustomerId() const { return customerId; }
    std::string getName() const { return name; }
    std::string getEmail() const { return email; }
    std::string getPhone() const { return phone; }
    CustomerSegment getSegment() const { return segment; }
    double getTotalPurchases() const { return totalPurchases; }
    int getLoyaltyPoints() const { return loyaltyPoints; }
    
    std::string getSegmentString() const {
        switch(segment) {
            case CustomerSegment::VIP: return "VIP";
            case CustomerSegment::PREMIUM: return "Premium";
            case CustomerSegment::REGULAR: return "Regular";
            case CustomerSegment::NEW: return "New";
            case CustomerSegment::AT_RISK: return "At-Risk";
            default: return "Unknown";
        }
    }
    
    static CustomerSegment stringToSegment(const std::string& str) {
        if (str == "VIP") return CustomerSegment::VIP;
        if (str == "Premium") return CustomerSegment::PREMIUM;
        if (str == "Regular") return CustomerSegment::REGULAR;
        if (str == "At-Risk") return CustomerSegment::AT_RISK;
        return CustomerSegment::NEW;
    }
    
    void display() const;
};

class CustomerManager {
private:
    Database* db;
    User* currentUser;
    
    // Automatic segmentation thresholds (can be configured)
    const double VIP_THRESHOLD = 20000.0;
    const double PREMIUM_THRESHOLD = 5000.0;
    const double REGULAR_THRESHOLD = 500.0;
    const int AT_RISK_DAYS = 90;
    
    /**
     * Determine customer segment based on purchase amount
     */
    CustomerSegment determineSegment(double totalPurchases, int daysSinceLastPurchase);
    
    /**
     * Generate automatic remark based on segment and spending
     */
    std::string generateAutoRemark(const Customer& customer);
    
    /**
     * Log activity
     */
    void logActivity(const std::string& activityType, const std::string& description);
    
public:
    CustomerManager(User* user);
    ~CustomerManager();
    
    /**
     * Create new customer
     */
    bool createCustomer(const std::string& name, const std::string& email,
                       const std::string& phone, const std::string& remarks = "");
    
    /**
     * Update customer information
     */
    bool updateCustomer(int customerId, const std::string& name,
                       const std::string& email, const std::string& phone,
                       const std::string& remarks);
    
    /**
     * Manually set customer segment (admin override)
     */
    bool setCustomerSegment(int customerId, CustomerSegment segment,
                           const std::string& reason);
    
    /**
     * Add remark/note to customer
     */
    bool addCustomerRemark(int customerId, const std::string& remark);
    
    /**
     * Get customer by ID
     */
    std::unique_ptr<Customer> getCustomer(int customerId);
    
    /**
     * Search customers
     */
    std::vector<Customer> searchCustomers(const std::string& searchTerm);
    
    /**
     * Get customers by segment
     */
    std::vector<Customer> getCustomersBySegment(CustomerSegment segment);
    
    /**
     * Get all customers
     */
    std::vector<Customer> getAllCustomers();
    
    /**
     * AUTOMATIC SEGMENTATION: Update all customer segments based on spending
     */
    int autoUpdateAllSegments();
    
    /**
     * AUTOMATIC: Update single customer segment after purchase
     */
    bool autoUpdateCustomerSegment(int customerId);
    
    /**
     * Get customers needing attention (at-risk, new without 2nd purchase)
     */
    std::vector<Customer> getCustomersNeedingAttention();
    
    /**
     * Get segment statistics
     */
    void displaySegmentStatistics();
    
    /**
     * Display customers list
     */
    void displayCustomers(const std::vector<Customer>& customers);
    
    /**
     * View customer purchase history
     */
    void viewCustomerPurchaseHistory(int customerId);
    
    /**
     * Display loyalty points history
     */
    void displayLoyaltyPointsHistory(int customerId);
    
    /**
     * Delete customer (mark as inactive)
     */
    bool deleteCustomer(int customerId);
};

#endif // CUSTOMER_MANAGER_H
