#ifndef MENU_HANDLERS_H
#define MENU_HANDLERS_H

#include "UserManager.h"
#include "CustomerManager.h"
#include "InventoryManager.h"
#include "SalesModule.h"
#include "ReportingModule.h"
#include "User.h"
#include "Product.h"

/**
 * Menu Handler Functions
 * Separated from main.cpp for better organization and maintainability
 */
class MenuHandlers {
public:
    /**
     * Handle user management menu (Superadmin/Admin only)
     */
    static void handleUserManagement(UserManager& userManager);
    
    /**
     * Handle inventory management menu
     */
    static void handleInventoryManagement(InventoryManager& invManager);
    
    /**
     * Handle customer management menu
     */
    static void handleCustomerManagement(CustomerManager& customerManager);
    
    /**
     * Handle sales processing menu
     */
    static void handleSalesProcessing(SalesModule& salesModule, User* currentUser);
    
    /**
     * Handle reporting menu
     */
    static void handleReporting(ReportingModule& reportingModule);
    
    /**
     * Handle AI features menu
     */
    static void handleAIFeatures(User* currentUser);
    
    /**
     * Get string input with validation
     */
    static std::string getInput(const std::string& prompt);
    
    /**
     * Get integer input with range validation
     */
    static int getIntInput(const std::string& prompt, int min = -1, int max = -1);
    
    /**
     * Get double input with range validation
     */
    static double getDoubleInput(const std::string& prompt, double min = 0.0, double max = 999999.99);
    
    /**
     * Select supplier from common list or enter custom
     */
    static std::string selectSupplier();
    
    /**
     * Print centered menu header with color
     */
    static void printMenuHeader(const std::string& title);
    
    /**
     * Print centered menu options with colors
     */
    static void printMenuOptions(const std::vector<std::string>& options);
    
    /**
     * Print section header centered and colored
     */
    static void printSectionTitle(const std::string& title);
    
    /**
     * Convert sequential number (#) to actual User ID
     * Returns -1 if invalid
     */
    static int getUserIdFromSequential(const std::vector<std::unique_ptr<User>>& users, int sequentialNum);
    
    /**
     * Convert sequential number (#) to actual Product ID
     * Returns -1 if invalid
     */
    static int getProductIdFromSequential(const std::vector<std::unique_ptr<Product>>& products, int sequentialNum);
    
    /**
     * Convert sequential number (#) to actual Customer ID
     * Returns -1 if invalid
     */
    static int getCustomerIdFromSequential(const std::vector<Customer>& customers, int sequentialNum);
    
    /**
     * Handle password change for any user (common function)
     */
    static void handleChangePassword(UserManager& userManager, User* currentUser);
};

#endif // MENU_HANDLERS_H
