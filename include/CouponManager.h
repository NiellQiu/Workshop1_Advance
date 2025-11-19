#ifndef COUPON_MANAGER_H
#define COUPON_MANAGER_H

#include "User.h"
#include "Database.h"
#include <string>
#include <vector>

/**
 * Coupon Manager
 * Handles coupon creation, viewing, and management
 */
class CouponManager {
private:
    Database* db;
    User* currentUser;
    
public:
    CouponManager(User* user);
    ~CouponManager();
    
    /**
     * Create a new coupon
     */
    bool createCoupon(const std::string& couponCode,
                     const std::string& description,
                     const std::string& discountType,
                     double discountValue,
                     double minPurchase,
                     double maxDiscount,
                     const std::string& validFrom,
                     const std::string& validUntil,
                     int usageLimit);
    
    /**
     * View all coupons
     */
    void viewCoupons();
    
    /**
     * View active coupons only
     */
    void viewActiveCoupons();
    
    /**
     * Check if coupon code already exists
     */
    bool couponCodeExists(const std::string& couponCode);
};

#endif // COUPON_MANAGER_H


