#ifndef SALES_MODULE_H
#define SALES_MODULE_H

#include "Product.h"
#include "User.h"
#include "Database.h"
#include <vector>
#include <memory>
#include <string>

/**
 * Discount Type Enumeration
 */
enum class DiscountType {
    NONE,
    PERCENTAGE,
    FIXED,
    COUPON
};

/**
 * Payment Method Enumeration
 */
enum class PaymentMethod {
    CASH,
    CARD,
    MOBILE,
    BANK_TRANSFER
};

/**
 * Cart Item
 */
struct CartItem {
    std::unique_ptr<Product> product;
    int quantity;
    double subtotal;
    double taxAmount;
    double total;
    
    CartItem(std::unique_ptr<Product> prod, int qty);
    void calculateTotals();
};

/**
 * Sale
 */
class Sale {
private:
    int saleId;
    std::string saleNumber;
    std::time_t saleDate;
    int userId;
    int customerId;
    double subtotal;
    double discountAmount;
    DiscountType discountType;
    std::string discountValue;
    double taxAmount;
    double totalAmount;
    PaymentMethod paymentMethod;
    double paymentAmount;
    double changeAmount;
    int loyaltyPoints;
    
public:
    Sale();
    
    void setSaleId(int id) { saleId = id; }
    void setSaleNumber(const std::string& num) { saleNumber = num; }
    void setSaleDate(std::time_t date) { saleDate = date; }
    void setUserId(int id) { userId = id; }
    void setCustomerId(int id) { customerId = id; }
    void setSubtotal(double amt) { subtotal = amt; }
    void setDiscountAmount(double amt) { discountAmount = amt; }
    void setDiscountType(DiscountType type) { discountType = type; }
    void setDiscountValue(const std::string& val) { discountValue = val; }
    void setTaxAmount(double amt) { taxAmount = amt; }
    void setTotalAmount(double amt) { totalAmount = amt; }
    void setPaymentMethod(PaymentMethod method) { paymentMethod = method; }
    void setPaymentAmount(double amt) { paymentAmount = amt; }
    void setChangeAmount(double amt) { changeAmount = amt; }
    void setLoyaltyPoints(int points) { loyaltyPoints = points; }
    
    int getSaleId() const { return saleId; }
    std::string getSaleNumber() const { return saleNumber; }
    std::time_t getSaleDate() const { return saleDate; }
    int getUserId() const { return userId; }
    int getCustomerId() const { return customerId; }
    double getSubtotal() const { return subtotal; }
    double getDiscountAmount() const { return discountAmount; }
    DiscountType getDiscountType() const { return discountType; }
    std::string getDiscountValue() const { return discountValue; }
    double getTaxAmount() const { return taxAmount; }
    double getTotalAmount() const { return totalAmount; }
    PaymentMethod getPaymentMethod() const { return paymentMethod; }
    double getPaymentAmount() const { return paymentAmount; }
    double getChangeAmount() const { return changeAmount; }
    int getLoyaltyPoints() const { return loyaltyPoints; }
};

/**
 * Sales Module
 * Handles checkout, discounts, tax calculations, and receipts
 */
class SalesModule {
private:
    Database* db;
    User* currentUser;
    std::vector<std::unique_ptr<CartItem>> cart;
    Sale currentSale;
    
    /**
     * Calculate cart totals
     */
    void calculateCartTotals();
    
    /**
     * Apply discount to sale
     */
    void applyDiscount(DiscountType type, double value, const std::string& code = "");
    
    /**
     * Validate coupon
     */
    bool validateCoupon(const std::string& couponCode, double& discountValue, 
                       DiscountType& type);
    
public:
    SalesModule(User* user);
    ~SalesModule();
    
    /**
     * Add item to cart
     */
    bool addToCart(const std::string& barcode, int quantity = 1);
    
    /**
     * Add item to cart by product ID
     */
    bool addToCartById(int productId, int quantity = 1);
    
    /**
     * Remove item from cart
     */
    bool removeFromCart(int index);
    
    /**
     * Update item quantity in cart
     */
    bool updateCartItemQuantity(int index, int newQuantity);
    
    /**
     * Clear cart
     */
    void clearCart();
    
    /**
     * Get cart items
     */
    const std::vector<std::unique_ptr<CartItem>>& getCartItems() const { return cart; }
    
    /**
     * Display cart
     */
    void displayCart();
    
    /**
     * Apply percentage discount
     */
    bool applyPercentageDiscount(double percentage);
    
    /**
     * Apply fixed amount discount
     */
    bool applyFixedDiscount(double amount);
    
    /**
     * Apply coupon discount
     */
    bool applyCoupon(const std::string& couponCode);
    
    /**
     * Display available coupons
     */
    void displayAvailableCoupons();
    
    /**
     * Checkout and process payment
     * @param customerId Customer ID (0 for walk-in/no customer)
     * @param method Payment method
     * @param paymentAmount Amount paid
     */
    bool checkout(int customerId, PaymentMethod method, double paymentAmount);
    
    /**
     * Generate and print receipt
     */
    void printReceipt(int saleId);
    
    /**
     * Get current sale subtotal
     */
    double getSubtotal() const;
    
    /**
     * Get current sale tax
     */
    double getTaxAmount() const;
    
    /**
     * Get current sale total
     */
    double getTotal() const;
    
    /**
     * Get discount amount
     */
    double getDiscountAmount() const;
    
    /**
     * Generate unique sale number
     */
    std::string generateSaleNumber();
};

#endif // SALES_MODULE_H
