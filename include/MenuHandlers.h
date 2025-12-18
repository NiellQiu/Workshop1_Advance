#ifndef MENU_HANDLERS_H
#define MENU_HANDLERS_H

#include "UserManager.h"
#include "CustomerManager.h"
#include "InventoryManager.h"
#include "SalesModule.h"
#include "ReportingModule.h"
#include "User.h"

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
};

#endif // MENU_HANDLERS_H
