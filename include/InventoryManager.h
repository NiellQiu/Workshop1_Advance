#ifndef INVENTORY_MANAGER_H
#define INVENTORY_MANAGER_H

#include "Product.h"
#include "User.h"
#include "Database.h"
#include <vector>
#include <memory>

/**
 * Transaction Type Enumeration
 */
enum class TransactionType {
    SALE,
    RESTOCK,
    ADJUSTMENT,
    AUDIT,
    RETURN
};

/**
 * Inventory Manager
 * Handles inventory tracking, stock updates, and alerts
 */
class InventoryManager {
private:
    Database* db;
    User* currentUser;
    
public:
    InventoryManager(User* user);
    ~InventoryManager();
    
    /**
     * Add new product
     */
    bool addProduct(const std::string& barcode, const std::string& name,
                   const std::string& description, int categoryId,
                   double price, double cost, int initialStock,
                   int reorderLevel, const std::string& supplier);
    
    /**
     * Update product information
     */
    bool updateProduct(int productId, const std::string& name,
                      const std::string& description, int categoryId,
                      double price, double cost, int reorderLevel,
                      const std::string& supplier);
    
    /**
     * Delete product (soft delete)
     */
    bool deleteProduct(int productId);
    
    /**
     * Get product by ID
     */
    std::unique_ptr<Product> getProductById(int productId);
    
    /**
     * Get product by barcode
     */
    std::unique_ptr<Product> getProductByBarcode(const std::string& barcode);
    
    /**
     * Search products by name
     */
    std::vector<std::unique_ptr<Product>> searchProducts(const std::string& searchTerm);
    
    /**
     * Get all products
     */
    std::vector<std::unique_ptr<Product>> getAllProducts();
    
    /**
     * Get low stock products
     */
    std::vector<std::unique_ptr<Product>> getLowStockProducts();
    
    /**
     * Update stock quantity
     */
    bool updateStock(int productId, int quantityChange, 
                    TransactionType type, const std::string& notes = "");
    
    /**
     * Restock product
     */
    bool restockProduct(int productId, int quantity, const std::string& notes = "");
    
    /**
     * Adjust stock (for audits and corrections)
     */
    bool adjustStock(int productId, int newQuantity, const std::string& notes);
    
    /**
     * Process barcode scan
     */
    std::unique_ptr<Product> scanBarcode(const std::string& barcode);
    
    /**
     * Get inventory value
     */
    double getInventoryValue();
    
    /**
     * Display products in a formatted table
     */
    void displayProducts(const std::vector<std::unique_ptr<Product>>& products);
    
    /**
     * Display low stock alerts
     */
    void displayLowStockAlerts();
    
    /**
     * Get inventory transaction history
     */
    void displayTransactionHistory(int productId, int limit = 20);
    
    /**
     * Display available categories
     */
    void displayCategories();
};

#endif // INVENTORY_MANAGER_H
