#include "SalesModule.h"
#include "InventoryManager.h"
#include "Utils.h"
#include "Config.h"
#include <iostream>
#include <iomanip>
#include <sstream>
#include <fstream>
#include <sys/stat.h>
#ifdef _WIN32
    #include <direct.h>
#endif

// CartItem implementation
CartItem::CartItem(std::unique_ptr<Product> prod, int qty)
    : product(std::move(prod)), quantity(qty), subtotal(0.0), taxAmount(0.0), total(0.0) {
    if (product && quantity > 0) {
        calculateTotals();
    }
}

void CartItem::calculateTotals() {
    try {
        if (!product || quantity <= 0) {
            subtotal = taxAmount = total = 0.0;
            return;
        }
        
        subtotal = product->getPrice() * quantity;
        taxAmount = (subtotal * product->getTaxRate()) / 100.0;
        total = subtotal + taxAmount;
        
    } catch (...) {
        std::cerr << "Error calculating cart item totals" << std::endl;
        subtotal = taxAmount = total = 0.0;
    }
}

// Sale implementation
Sale::Sale() 
    : saleId(0), saleNumber(""), saleDate(0), userId(0), customerId(0),
      subtotal(0.0), discountAmount(0.0), discountType(DiscountType::NONE), 
      taxAmount(0.0), totalAmount(0.0), paymentMethod(PaymentMethod::CASH), 
      paymentAmount(0.0), changeAmount(0.0), loyaltyPoints(0) {
}

// SalesModule implementation
SalesModule::SalesModule(User* user) : db(nullptr), currentUser(user) {
    try {
        db = Database::getInstance();
        if (!db) {
            std::cerr << "Error: Failed to get database instance" << std::endl;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error initializing SalesModule: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error initializing SalesModule" << std::endl;
    }
}

SalesModule::~SalesModule() {
    clearCart();
}

bool SalesModule::addToCart(const std::string& barcode, int quantity) {
    try {
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        if (!Utils::isValidBarcode(barcode)) {
            std::cerr << "Error: Invalid barcode format" << std::endl;
            return false;
        }
        
        if (quantity <= 0 || quantity > 10000) {
            std::cerr << "Error: Invalid quantity (must be 1-10000)" << std::endl;
            return false;
        }
        
        // Get product from database
        InventoryManager invManager(currentUser);
        auto product = invManager.getProductByBarcode(barcode);
        
        if (!product) {
            std::cerr << "Error: Product not found with barcode: " << barcode << std::endl;
            return false;
        }
        
        // Check stock availability
        if (product->getStockQuantity() < quantity) {
            std::cerr << "Error: Insufficient stock. Available: " 
                      << product->getStockQuantity() << std::endl;
            return false;
        }
        
        // Check if product already in cart
        bool found = false;
        for (auto& item : cart) {
            if (item && item->product && 
                item->product->getProductId() == product->getProductId()) {
                int newQty = item->quantity + quantity;
                if (newQty > product->getStockQuantity()) {
                    std::cerr << "Error: Total quantity exceeds available stock" << std::endl;
                    return false;
                }
                item->quantity = newQty;
                item->calculateTotals();
                found = true;
                break;
            }
        }
        
        if (!found) {
            auto cartItem = std::make_unique<CartItem>(std::move(product), quantity);
            cart.push_back(std::move(cartItem));
        }
        
        calculateCartTotals();
        std::cout << "Product added to cart successfully!" << std::endl;
        return true;
        
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error: " << e.what() << std::endl;
        return false;
    } catch (const std::exception& e) {
        std::cerr << "Error adding to cart: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error adding to cart" << std::endl;
        return false;
    }
}

bool SalesModule::addToCartById(int productId, int quantity) {
    try {
        if (productId <= 0) {
            std::cerr << "Error: Invalid product ID" << std::endl;
            return false;
        }
        
        InventoryManager invManager(currentUser);
        auto product = invManager.getProductById(productId);
        
        if (!product) {
            std::cerr << "Error: Product not found" << std::endl;
            return false;
        }
        
        return addToCart(product->getBarcode(), quantity);
        
    } catch (...) {
        std::cerr << "Error adding to cart by ID" << std::endl;
        return false;
    }
}

bool SalesModule::removeFromCart(int index) {
    try {
        if (index < 0 || index >= static_cast<int>(cart.size())) {
            std::cerr << "Error: Invalid cart index" << std::endl;
            return false;
        }
        
        cart.erase(cart.begin() + index);
        calculateCartTotals();
        
        std::cout << "Item removed from cart" << std::endl;
        return true;
        
    } catch (const std::exception& e) {
        std::cerr << "Error removing from cart: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error removing from cart" << std::endl;
        return false;
    }
}

bool SalesModule::updateCartItemQuantity(int index, int newQuantity) {
    try {
        if (index < 0 || index >= static_cast<int>(cart.size())) {
            std::cerr << "Error: Invalid cart index" << std::endl;
            return false;
        }
        
        if (newQuantity <= 0) {
            return removeFromCart(index);
        }
        
        if (newQuantity > 10000) {
            std::cerr << "Error: Quantity too large" << std::endl;
            return false;
        }
        
        auto& item = cart[index];
        if (!item || !item->product) {
            std::cerr << "Error: Invalid cart item" << std::endl;
            return false;
        }
        
        if (newQuantity > item->product->getStockQuantity()) {
            std::cerr << "Error: Insufficient stock" << std::endl;
            return false;
        }
        
        item->quantity = newQuantity;
        item->calculateTotals();
        calculateCartTotals();
        
        std::cout << "Quantity updated successfully" << std::endl;
        return true;
        
    } catch (...) {
        std::cerr << "Error updating cart item quantity" << std::endl;
        return false;
    }
}

void SalesModule::clearCart() {
    try {
        cart.clear();
        currentSale = Sale();
    } catch (...) {
        std::cerr << "Error clearing cart" << std::endl;
    }
}

void SalesModule::displayCart() {
    try {
        if (cart.empty()) {
            std::cout << "\nCart is empty." << std::endl;
            return;
        }
        
        UI::printHeader("SHOPPING CART", 60);
        
        std::vector<std::string> headers = {"#", "Product", "Price", "Qty", "Subtotal", "Tax", "Total"};
        std::vector<int> widths = {3, 30, 10, 5, 12, 10, 12};
        
        Utils::printTableHeader(headers, widths);
        
        for (int i = 0; i < static_cast<int>(cart.size()); ++i) {
            const auto& item = cart[i];
            if (!item || !item->product) continue;
            
            std::vector<std::string> row = {
                std::to_string(i + 1),
                item->product->getProductName(),
                Utils::formatCurrency(item->product->getPrice()),
                std::to_string(item->quantity),
                Utils::formatCurrency(item->subtotal),
                Utils::formatCurrency(item->taxAmount),
                Utils::formatCurrency(item->total)
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        
        std::cout << "\n";
        std::cout << UI::COLOR_BRIGHT_YELLOW << std::right << std::setw(75) << "Subtotal: " 
                  << Utils::formatCurrency(currentSale.getSubtotal()) << UI::COLOR_RESET << std::endl;
        
        if (currentSale.getDiscountAmount() > 0) {
            std::cout << UI::COLOR_BRIGHT_GREEN << std::right << std::setw(75) << "Discount: -"
                      << Utils::formatCurrency(currentSale.getDiscountAmount()) << UI::COLOR_RESET << std::endl;
        }
        
        std::cout << UI::COLOR_BRIGHT_YELLOW << std::right << std::setw(75) << "Tax: "
                  << Utils::formatCurrency(currentSale.getTaxAmount()) << UI::COLOR_RESET << std::endl;
        
        std::cout << "\n";
        std::cout << UI::COLOR_BRIGHT_GREEN << UI::COLOR_BOLD << std::right << std::setw(75) << "╔═══════════════════════════════════╗" << UI::COLOR_RESET << std::endl;
        std::cout << UI::COLOR_BRIGHT_GREEN << UI::COLOR_BOLD << std::right << std::setw(60) << "║  💰 TOTAL TO PAY: " 
                  << Utils::formatCurrency(currentSale.getTotalAmount()) << "  ║" << UI::COLOR_RESET << std::endl;
        std::cout << UI::COLOR_BRIGHT_GREEN << UI::COLOR_BOLD << std::right << std::setw(75) << "╚═══════════════════════════════════╝" << UI::COLOR_RESET << std::endl;
        
        std::cout << "\n" << UI::COLOR_BRIGHT_CYAN << std::right << std::setw(75) << "👉 Enter this amount to proceed with checkout" << UI::COLOR_RESET << std::endl;
        std::cout << UI::COLOR_CYAN << std::right << std::setw(75) << "=====================================" << UI::COLOR_RESET << std::endl;
        
    } catch (...) {
        std::cerr << "Error displaying cart" << std::endl;
    }
}

void SalesModule::calculateCartTotals() {
    try {
        double subtotal = 0.0;
        double taxAmount = 0.0;
        
        for (const auto& item : cart) {
            if (item) {
                subtotal += item->subtotal;
                taxAmount += item->taxAmount;
            }
        }
        
        currentSale.setSubtotal(subtotal);
        currentSale.setTaxAmount(taxAmount);
        
        // Apply discount if set
        double total = subtotal + taxAmount - currentSale.getDiscountAmount();
        if (total < 0) total = 0;
        
        currentSale.setTotalAmount(total);
        
    } catch (...) {
        std::cerr << "Error calculating cart totals" << std::endl;
    }
}

bool SalesModule::applyPercentageDiscount(double percentage) {
    try {
        if (percentage < 0.0 || percentage > 100.0) {
            std::cerr << "Error: Percentage must be between 0 and 100" << std::endl;
            return false;
        }
        
        if (cart.empty()) {
            std::cerr << "Error: Cart is empty" << std::endl;
            return false;
        }
        
        double discountAmount = (currentSale.getSubtotal() * percentage) / 100.0;
        currentSale.setDiscountAmount(discountAmount);
        currentSale.setDiscountType(DiscountType::PERCENTAGE);
        currentSale.setDiscountValue(std::to_string(percentage) + "%");
        
        calculateCartTotals();
        
        std::cout << "Percentage discount applied: " << percentage << "% (-"
                  << Utils::formatCurrency(discountAmount) << ")" << std::endl;
        
        return true;
        
    } catch (...) {
        std::cerr << "Error applying percentage discount" << std::endl;
        return false;
    }
}

bool SalesModule::applyFixedDiscount(double amount) {
    try {
        if (amount < 0.0 || amount > currentSale.getSubtotal()) {
            std::cerr << "Error: Invalid discount amount" << std::endl;
            return false;
        }
        
        if (cart.empty()) {
            std::cerr << "Error: Cart is empty" << std::endl;
            return false;
        }
        
        currentSale.setDiscountAmount(amount);
        currentSale.setDiscountType(DiscountType::FIXED);
        currentSale.setDiscountValue(Utils::formatCurrency(amount));
        
        calculateCartTotals();
        
        std::cout << "Fixed discount applied: -" << Utils::formatCurrency(amount) << std::endl;
        
        return true;
        
    } catch (...) {
        std::cerr << "Error applying fixed discount" << std::endl;
        return false;
    }
}

bool SalesModule::applyCoupon(const std::string& couponCode) {
    try {
        if (couponCode.empty()) {
            std::cerr << "Error: Coupon code cannot be empty" << std::endl;
            return false;
        }
        
        if (cart.empty()) {
            std::cerr << "Error: Cart is empty" << std::endl;
            return false;
        }
        
        double discountValue = 0.0;
        DiscountType type = DiscountType::NONE;
        
        if (validateCoupon(couponCode, discountValue, type)) {
            double discountAmount = 0.0;
            
            if (type == DiscountType::PERCENTAGE) {
                discountAmount = (currentSale.getSubtotal() * discountValue) / 100.0;
            } else if (type == DiscountType::FIXED) {
                discountAmount = discountValue;
            }
            
            currentSale.setDiscountAmount(discountAmount);
            currentSale.setDiscountType(DiscountType::COUPON);
            currentSale.setDiscountValue(couponCode);
            
            calculateCartTotals();
            
            std::cout << "Coupon applied successfully: " << couponCode 
                      << " (-" << Utils::formatCurrency(discountAmount) << ")" << std::endl;
            
            return true;
        }
        
        return false;
        
    } catch (...) {
        std::cerr << "Error applying coupon" << std::endl;
        return false;
    }
}

bool SalesModule::validateCoupon(const std::string& couponCode, double& discountValue,
                                DiscountType& type) {
    try {
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "SELECT discount_type, discount_value, min_purchase, "
                          "max_discount, usage_limit, times_used, valid_from, valid_until "
                          "FROM coupons WHERE coupon_code = ? AND is_active = TRUE";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, couponCode);
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res || !res->next()) {
            std::cerr << "Error: Invalid or inactive coupon code" << std::endl;
            return false;
        }
        
        // Check validity dates
        std::string validFrom = res->getString("valid_from");
        std::string validUntil = res->getString("valid_until");
        std::string currentDate = Utils::getCurrentDate();
        
        if (currentDate < validFrom || currentDate > validUntil) {
            std::cerr << "Error: Coupon is not valid for current date" << std::endl;
            return false;
        }
        
        // Check minimum purchase amount
        double minPurchase = res->getDouble("min_purchase");
        if (currentSale.getSubtotal() < minPurchase) {
            std::cerr << "Error: Minimum purchase amount not met. Required: "
                      << Utils::formatCurrency(minPurchase) << std::endl;
            return false;
        }
        
        // Check usage limit
        int usageLimit = res->getInt("usage_limit");
        int timesUsed = res->getInt("times_used");
        
        if (usageLimit > 0 && timesUsed >= usageLimit) {
            std::cerr << "Error: Coupon usage limit exceeded" << std::endl;
            return false;
        }
        
        // Get discount details
        std::string discType = res->getString("discount_type");
        discountValue = res->getDouble("discount_value");
        
        if (discType == "PERCENTAGE") {
            type = DiscountType::PERCENTAGE;
            double maxDiscount = res->getDouble("max_discount");
            if (maxDiscount > 0) {
                double calculated = (currentSale.getSubtotal() * discountValue) / 100.0;
                if (calculated > maxDiscount) {
                    discountValue = (maxDiscount / currentSale.getSubtotal()) * 100.0;
                }
            }
        } else if (discType == "FIXED") {
            type = DiscountType::FIXED;
        } else {
            std::cerr << "Error: Unknown discount type" << std::endl;
            return false;
        }
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error validating coupon: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error validating coupon" << std::endl;
        return false;
    }
}

void SalesModule::displayAvailableCoupons() {
    try {
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return;
        }
        
        std::string currentDate = Utils::getCurrentDate();
        
        std::string query = "SELECT coupon_code, description, discount_type, discount_value, "
                          "min_purchase, max_discount, valid_from, valid_until, "
                          "usage_limit, times_used, is_active "
                          "FROM coupons "
                          "WHERE is_active = 1 AND valid_from <= ? AND valid_until >= ? "
                          "ORDER BY discount_value DESC";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error preparing statement" << std::endl;
            return;
        }
        
        pstmt->setString(1, currentDate);
        pstmt->setString(2, currentDate);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res) {
            std::cerr << "Error fetching coupons" << std::endl;
            return;
        }
        
        UI::printHeader("AVAILABLE COUPONS/VOUCHERS", 60);
        std::cout << std::left << std::setw(15) << "Code"
                  << std::setw(30) << "Description"
                  << std::setw(12) << "Discount"
                  << std::setw(15) << "Min Purchase"
                  << std::setw(12) << "Valid Until" << std::endl;
        std::cout << std::string(84, '=') << std::endl;
        
        int count = 0;
        while (res->next()) {
            std::string couponCode = res->getString("coupon_code");
            std::string description = res->getString("description");
            std::string discountType = res->getString("discount_type");
            double discountValue = res->getDouble("discount_value");
            double minPurchase = res->getDouble("min_purchase");
            double maxDiscount = res->getDouble("max_discount");
            std::string validUntil = res->getString("valid_until");
            int usageLimit = res->getInt("usage_limit");
            int timesUsed = res->getInt("times_used");
            
            // Check if usage limit reached
            if (usageLimit > 0 && timesUsed >= usageLimit) {
                continue;  // Skip this coupon
            }
            
            count++;
            
            std::string discountStr;
            if (discountType == "PERCENTAGE") {
                discountStr = std::to_string((int)discountValue) + "%";
                if (maxDiscount > 0) {
                    discountStr += " (max " + Utils::formatCurrency(maxDiscount) + ")";
                }
            } else {
                discountStr = Utils::formatCurrency(discountValue);
            }
            
            std::cout << std::left << std::setw(15) << couponCode
                      << std::setw(30) << description.substr(0, 28)
                      << std::setw(12) << discountStr
                      << std::setw(15) << Utils::formatCurrency(minPurchase)
                      << std::setw(12) << validUntil << std::endl;
        }
        
        std::cout << std::string(84, '=') << std::endl;
        std::cout << "Total: " << count << " active coupons" << std::endl;
        
        if (count == 0) {
            std::cout << "\n[!] No active coupons available at this time." << std::endl;
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Error displaying coupons" << std::endl;
    }
}

bool SalesModule::checkout(int customerId, PaymentMethod method, double paymentAmount) {
    try {
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        if (cart.empty()) {
            std::cerr << "Error: Cart is empty" << std::endl;
            return false;
        }
        
        if (paymentAmount < currentSale.getTotalAmount()) {
            std::cerr << "Error: Insufficient payment. Required: "
                      << Utils::formatCurrency(currentSale.getTotalAmount())
                      << ", Provided: " << Utils::formatCurrency(paymentAmount) << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        // Begin transaction
        try {
            db->beginTransaction();
            
            // Generate sale number
            std::string saleNumber = generateSaleNumber();
            currentSale.setSaleNumber(saleNumber);
            currentSale.setUserId(currentUser->getUserId());
            currentSale.setPaymentMethod(method);
            currentSale.setPaymentAmount(paymentAmount);
            currentSale.setChangeAmount(paymentAmount - currentSale.getTotalAmount());
            
            // Calculate loyalty points (1 point per $10 spent - luxury brand standard)
            int loyaltyPoints = static_cast<int>(currentSale.getTotalAmount() / 10.0);
            currentSale.setLoyaltyPoints(loyaltyPoints);
            
            // Insert sale record
            std::string paymentMethodStr;
            switch (method) {
                case PaymentMethod::CASH: paymentMethodStr = "CASH"; break;
                case PaymentMethod::CARD: paymentMethodStr = "CARD"; break;
                case PaymentMethod::MOBILE: paymentMethodStr = "MOBILE"; break;
                case PaymentMethod::BANK_TRANSFER: paymentMethodStr = "BANK_TRANSFER"; break;
                default: paymentMethodStr = "CASH"; break;
            }
            
            std::string discountTypeStr = "NONE";
            if (currentSale.getDiscountType() == DiscountType::PERCENTAGE) discountTypeStr = "PERCENTAGE";
            else if (currentSale.getDiscountType() == DiscountType::FIXED) discountTypeStr = "FIXED";
            else if (currentSale.getDiscountType() == DiscountType::COUPON) discountTypeStr = "COUPON";
            
            // Update query to include customer_id
            std::string saleQuery = "INSERT INTO sales (customer_id, sale_number, user_id, subtotal, "
                                   "discount_amount, discount_type, discount_value, tax_amount, "
                                   "total_amount, payment_method, payment_amount, change_amount, "
                                   "loyalty_points_earned) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            auto salePstmt = db->prepareStatement(saleQuery);
            if (!salePstmt) {
                throw std::runtime_error("Failed to prepare sale statement");
            }
            
            // Set customer_id (NULL if 0)
            if (customerId > 0) {
                salePstmt->setInt(1, customerId);
            } else {
                salePstmt->setNull(1, 0);
            }
            salePstmt->setString(2, saleNumber);
            salePstmt->setInt(3, currentSale.getUserId());
            salePstmt->setDouble(4, currentSale.getSubtotal());
            salePstmt->setDouble(5, currentSale.getDiscountAmount());
            salePstmt->setString(6, discountTypeStr);
            salePstmt->setString(7, currentSale.getDiscountValue());
            salePstmt->setDouble(8, currentSale.getTaxAmount());
            salePstmt->setDouble(9, currentSale.getTotalAmount());
            salePstmt->setString(10, paymentMethodStr);
            salePstmt->setDouble(11, paymentAmount);
            salePstmt->setDouble(12, currentSale.getChangeAmount());
            salePstmt->setInt(13, loyaltyPoints);
            
            salePstmt->executeUpdate();
            
            // Get sale ID
            int saleId = 0;
            auto idRes = db->executeQuery("SELECT LAST_INSERT_ID() as id");
            if (idRes && idRes->next()) {
                saleId = idRes->getInt("id");
            } else {
                throw std::runtime_error("Failed to get sale ID");
            }
            
            // Insert sale items and update inventory
            InventoryManager invManager(currentUser);
            
            for (const auto& item : cart) {
                if (!item || !item->product) continue;
                
                // Insert sale item
                std::string itemQuery = "INSERT INTO sale_items (sale_id, product_id, quantity, "
                                       "unit_price, subtotal, tax_amount, total) "
                                       "VALUES (?, ?, ?, ?, ?, ?, ?)";
                
                auto itemPstmt = db->prepareStatement(itemQuery);
                if (!itemPstmt) {
                    throw std::runtime_error("Failed to prepare sale item statement");
                }
                
                itemPstmt->setInt(1, saleId);
                itemPstmt->setInt(2, item->product->getProductId());
                itemPstmt->setInt(3, item->quantity);
                itemPstmt->setDouble(4, item->product->getPrice());
                itemPstmt->setDouble(5, item->subtotal);
                itemPstmt->setDouble(6, item->taxAmount);
                itemPstmt->setDouble(7, item->total);
                
                itemPstmt->executeUpdate();
                
                // Update inventory
                if (!invManager.updateStock(item->product->getProductId(), 
                                           -item->quantity, 
                                           TransactionType::SALE, 
                                           "Sale #" + saleNumber)) {
                    throw std::runtime_error("Failed to update inventory");
                }
            }
            
            // Update coupon usage if applicable
            if (currentSale.getDiscountType() == DiscountType::COUPON) {
                std::string updateCoupon = "UPDATE coupons SET times_used = times_used + 1 "
                                          "WHERE coupon_code = ?";
                auto couponStmt = db->prepareStatement(updateCoupon);
                if (couponStmt) {
                    couponStmt->setString(1, currentSale.getDiscountValue());
                    couponStmt->executeUpdate();
                }
            }
            
            // UPDATE CUSTOMER: total_purchases, loyalty_points, last_purchase_date
            if (customerId > 0) {
                // Update customer totals
                std::string updateCustomerQuery = 
                    "UPDATE customers SET "
                    "total_purchases = total_purchases + ?, "
                    "loyalty_points = loyalty_points + ?, "
                    "last_purchase_date = CURDATE() "
                    "WHERE customer_id = ?";
                
                auto custStmt = db->prepareStatement(updateCustomerQuery);
                if (custStmt) {
                    custStmt->setDouble(1, currentSale.getTotalAmount());
                    custStmt->setInt(2, loyaltyPoints);
                    custStmt->setInt(3, customerId);
                    custStmt->executeUpdate();
                }
                
                // Insert loyalty points transaction record
                std::string loyaltyQuery = 
                    "INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) "
                    "VALUES (?, ?, 'EARNED', ?, ?)";
                
                auto loyaltyStmt = db->prepareStatement(loyaltyQuery);
                if (loyaltyStmt) {
                    loyaltyStmt->setInt(1, customerId);
                    loyaltyStmt->setInt(2, loyaltyPoints);
                    loyaltyStmt->setInt(3, saleId);
                    loyaltyStmt->setString(4, "Earned from sale #" + saleNumber);
                    loyaltyStmt->executeUpdate();
                }
            }
            
            // Commit transaction
            db->commit();
            
            std::cout << "\n"; UI::printSuccess("SALE COMPLETED SUCCESSFULLY!");
            std::cout << "Sale Number: " << saleNumber << std::endl;
            std::cout << "Change: " << Utils::formatCurrency(currentSale.getChangeAmount()) << std::endl;
            std::cout << "Loyalty Points Earned: " << loyaltyPoints << std::endl;
            
            // Print receipt
            printReceipt(saleId);
            
            // Clear cart
            clearCart();
            
            return true;
            
        } catch (const std::exception& e) {
            db->rollback();
            std::cerr << "Transaction failed: " << e.what() << std::endl;
            return false;
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error during checkout: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error during checkout" << std::endl;
        return false;
    }
}

void SalesModule::printReceipt(int saleId) {
    try {
        Config* config = Config::getInstance();
        if (!config) return;
        
        std::cout << "\n";
        std::cout << "========================================" << std::endl;
        std::cout << "      " << config->COMPANY_NAME << std::endl;
        std::cout << "           SALES RECEIPT" << std::endl;
        std::cout << "========================================" << std::endl;
        std::cout << "Sale Number: " << currentSale.getSaleNumber() << std::endl;
        std::cout << "Date: " << Utils::getCurrentDateTime() << std::endl;
        std::cout << "Cashier: " << currentUser->getFullName() << std::endl;
        std::cout << "========================================" << std::endl;
        
        for (const auto& item : cart) {
            if (!item || !item->product) continue;
            
            std::cout << item->product->getProductName() << std::endl;
            std::cout << "  " << item->quantity << " x " 
                      << Utils::formatCurrency(item->product->getPrice())
                      << " = " << Utils::formatCurrency(item->total) << std::endl;
        }
        
        std::cout << "========================================" << std::endl;
        std::cout << "Subtotal:     " << std::right << std::setw(20) 
                  << Utils::formatCurrency(currentSale.getSubtotal()) << std::endl;
        
        if (currentSale.getDiscountAmount() > 0) {
            std::cout << "Discount:     " << std::right << std::setw(20)
                      << "-" << Utils::formatCurrency(currentSale.getDiscountAmount()) << std::endl;
        }
        
        std::cout << "Tax:          " << std::right << std::setw(20)
                  << Utils::formatCurrency(currentSale.getTaxAmount()) << std::endl;
        std::cout << "========================================" << std::endl;
        std::cout << "TOTAL:        " << std::right << std::setw(20)
                  << Utils::formatCurrency(currentSale.getTotalAmount()) << std::endl;
        std::cout << "Payment:      " << std::right << std::setw(20)
                  << Utils::formatCurrency(currentSale.getPaymentAmount()) << std::endl;
        std::cout << "Change:       " << std::right << std::setw(20)
                  << Utils::formatCurrency(currentSale.getChangeAmount()) << std::endl;
        std::cout << "========================================" << std::endl;
        std::cout << "Loyalty Points Earned: " << currentSale.getLoyaltyPoints() << std::endl;
        
        // Show total loyalty points if customer is registered
        if (currentSale.getCustomerId() > 0) {
            try {
                Database* db = Database::getInstance();
                std::string query = "SELECT loyalty_points FROM customers WHERE customer_id = ?";
                auto stmt = db->prepareStatement(query);
                stmt->setInt(1, currentSale.getCustomerId());
                auto result = stmt->executeQuery();
                
                if (result && result->next()) {
                    int totalPoints = result->getInt("loyalty_points");
                    std::cout << "Total Loyalty Points:  " << totalPoints << " pts" << std::endl;
                }
            } catch (const std::exception&) {
                // Silently fail if can't fetch points (unused variable removed)
            }
        }
        
        std::cout << "========================================" << std::endl;
        std::cout << "     Thank you for shopping with us!" << std::endl;
        std::cout << "========================================\n" << std::endl;
        
        // Save receipt to file
        // Create receipts directory if it doesn't exist
        #ifdef _WIN32
            _mkdir("receipts");
        #else
            mkdir("receipts", 0755);
        #endif
        
        std::string filename = "receipts/receipt_" + currentSale.getSaleNumber() + ".txt";
        std::ofstream receiptFile(filename);
        
        // Show receipt save notification
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN 
                  << "[✓] Receipt automatically saved: " << filename << UI::COLOR_RESET << std::endl;
        
        if (receiptFile.is_open()) {
            // Write receipt content to file
            receiptFile << "========================================\n";
            receiptFile << "      " << config->COMPANY_NAME << "\n";
            receiptFile << "           SALES RECEIPT\n";
            receiptFile << "========================================\n";
            receiptFile << "Sale Number: " << currentSale.getSaleNumber() << "\n";
            receiptFile << "Date: " << Utils::getCurrentDateTime() << "\n";
            receiptFile << "Cashier: " << currentUser->getFullName() << "\n";
            receiptFile << "========================================\n";
            
            for (const auto& item : cart) {
                if (!item || !item->product) continue;
                receiptFile << item->product->getProductName() << "\n";
                receiptFile << "  " << item->quantity << " x " 
                           << Utils::formatCurrency(item->product->getPrice())
                           << " = " << Utils::formatCurrency(item->total) << "\n";
            }
            
            receiptFile << "========================================\n";
            receiptFile << "Subtotal:     " << Utils::formatCurrency(currentSale.getSubtotal()) << "\n";
            
            if (currentSale.getDiscountAmount() > 0) {
                receiptFile << "Discount:     -" << Utils::formatCurrency(currentSale.getDiscountAmount()) << "\n";
            }
            
            receiptFile << "Tax:          " << Utils::formatCurrency(currentSale.getTaxAmount()) << "\n";
            receiptFile << "========================================\n";
            receiptFile << "TOTAL:        " << Utils::formatCurrency(currentSale.getTotalAmount()) << "\n";
            receiptFile << "Payment:      " << Utils::formatCurrency(currentSale.getPaymentAmount()) << "\n";
            receiptFile << "Change:       " << Utils::formatCurrency(currentSale.getChangeAmount()) << "\n";
            receiptFile << "========================================\n";
            receiptFile << "Loyalty Points Earned: " << currentSale.getLoyaltyPoints() << "\n";
            
            // Show total loyalty points if customer is registered
            if (currentSale.getCustomerId() > 0) {
                try {
                    Database* db = Database::getInstance();
                    std::string query = "SELECT loyalty_points FROM customers WHERE customer_id = ?";
                    auto stmt = db->prepareStatement(query);
                    stmt->setInt(1, currentSale.getCustomerId());
                    auto result = stmt->executeQuery();
                    
                    if (result && result->next()) {
                        int totalPoints = result->getInt("loyalty_points");
                        receiptFile << "Total Loyalty Points:  " << totalPoints << " pts\n";
                    }
                } catch (...) {
                    // Ignore if can't fetch
                }
            }
            
            receiptFile << "========================================\n";
            receiptFile << "     Thank you for shopping with us!\n";
            receiptFile << "========================================\n";
            receiptFile.close();
            
            std::cout << "[OK] Receipt saved to: " << filename << std::endl;
        } else {
            std::cerr << "[!] Warning: Could not save receipt file" << std::endl;
        }
        
    } catch (...) {
        std::cerr << "Error printing receipt" << std::endl;
    }
}

std::string SalesModule::generateSaleNumber() {
    try {
        std::time_t now = std::time(nullptr);
        std::tm ltm_buf;
        std::tm* ltm = nullptr;
        
        #ifdef _WIN32
            localtime_s(&ltm_buf, &now);
            ltm = &ltm_buf;
        #else
            ltm = std::localtime(&now);
        #endif
        
        if (!ltm) return "SALE000000";
        
        std::ostringstream oss;
        oss << "SALE" 
            << std::setfill('0')
            << std::setw(4) << (1900 + ltm->tm_year)
            << std::setw(2) << (1 + ltm->tm_mon)
            << std::setw(2) << ltm->tm_mday
            << std::setw(2) << ltm->tm_hour
            << std::setw(2) << ltm->tm_min
            << std::setw(2) << ltm->tm_sec;
        
        return oss.str();
        
    } catch (...) {
        return "SALE" + Utils::generateRandomString(10);
    }
}

double SalesModule::getSubtotal() const {
    return currentSale.getSubtotal();
}

double SalesModule::getTaxAmount() const {
    return currentSale.getTaxAmount();
}

double SalesModule::getTotal() const {
    return currentSale.getTotalAmount();
}

double SalesModule::getDiscountAmount() const {
    return currentSale.getDiscountAmount();
}
