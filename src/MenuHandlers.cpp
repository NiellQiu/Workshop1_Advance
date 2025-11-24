#include "MenuHandlers.h"
#include "AIForecasting.h"
#include "AIAnalytics.h"
#include "CouponManager.h"
#include "Utils.h"
#include "Database.h"
#include "AuthManager.h"
#include <iostream>
#include <iomanip>
#include <sstream>
#include <limits>

void MenuHandlers::handleUserManagement(UserManager& userManager, AuthManager* authManager) {
    try {
        Utils::clearScreen();
        UI::printHeader("USER MANAGEMENT", 60);
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. View All Users" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Create New User" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Update User" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Delete User (Permanent)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. Reset User Password" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "6. Activate/Deactivate User Account" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "7. Unlock User Account (Clear Failed Logins)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Main Menu" << UI::COLOR_RESET << std::endl;
        UI::printLine('=', 60);
        
        int choice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 7);
        
        // Update activity on choice
        if (authManager) {
            authManager->updateLastActivity();
        }
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                Utils::clearScreen();
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                Utils::pause();
                break;
            }
            
            case 2: {
                Utils::clearScreen();
                // Display all users first for reference
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Create New User ===");
                UI::printInfo("Enter 0 at any prompt to cancel");
                
                std::string username = getInput("Username: ");
                if (username == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                // Validate length (3-50 characters)
                if (!Utils::isValidLength(username, 3, 50)) {
                    UI::printError("Username must be 3-50 characters long");
                    Utils::pause();
                    break;
                }
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_YELLOW << "Password: " << UI::COLOR_RESET;
                std::string password = Utils::getPasswordInput();
                std::cout << std::endl;  // Add newline after password input
                
                // Email input with helpful tips
                std::cout << std::endl;
                UI::printTip("Email is required for password recovery and system notifications");
                UI::printInfo("Format: user@example.com");
                std::string email = getInput("Email: ");
                if (email == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                std::string fullName = getInput("Full Name: ");
                // Validate length (1-100 characters)
                if (!Utils::isValidLength(fullName, 1, 100)) {
                    UI::printError("Full name must be 1-100 characters long");
                    Utils::pause();
                    break;
                }
                
                UI::printSectionTitle("=== Select Role ===");
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Superadmin" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Admin" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Sales Associate" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Store Manager" << UI::COLOR_RESET << std::endl;
                
                int roleChoice = getIntInput("Role: ", 1, 4);
                UserRole role;
                
                switch (roleChoice) {
                    case 1: role = UserRole::SUPERADMIN; break;
                    case 2: role = UserRole::ADMIN; break;
                    case 3: role = UserRole::SALES_ASSOCIATE; break;
                    case 4: role = UserRole::STORE_MANAGER; break;
                    default: role = UserRole::SALES_ASSOCIATE; break;
                }
                
                userManager.createUser(username, password, email, fullName, role);
                Utils::pause();
                break;
            }
            
            case 3: {
                Utils::clearScreen();
                // Display all users first
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Update User ===");
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int userId = getUserIdFromSequential(users, sequentialNum);
                if (userId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                // Get current user data to display
                auto currentUser = userManager.getUserById(userId);
                if (!currentUser) {
                    UI::printError("User not found!");
                    Utils::pause();
                    break;
                }
                
                std::cout << "\n";
                UI::printSectionTitle("=== Current User Information ===");
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_CYAN << "Username: " << UI::COLOR_RESET << currentUser->getUsername() << std::endl;
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_CYAN << "Email: " << UI::COLOR_RESET << currentUser->getEmail() << std::endl;
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_CYAN << "Full Name: " << UI::COLOR_RESET << currentUser->getFullName() << std::endl;
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_CYAN << "Role: " << UI::COLOR_RESET << currentUser->getRoleString() << std::endl;
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_CYAN << "Status: " << UI::COLOR_RESET << (currentUser->getIsActive() ? "Active" : "Inactive") << std::endl;
                std::cout << "\n";
                
                UI::printSectionTitle("=== Update User Information ===");
                UI::printInfo("Press Enter to keep current value");
                
                std::string email = getInput("Email [" + currentUser->getEmail() + "]: ");
                if (email.empty()) email = currentUser->getEmail();
                
                std::string fullName = getInput("Full Name [" + currentUser->getFullName() + "]: ");
                if (fullName.empty()) fullName = currentUser->getFullName();
                
                UI::printSectionTitle("=== Select New Role ===");
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_CYAN << "Current Role: " << UI::COLOR_RESET << currentUser->getRoleString() << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Superadmin" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Admin" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Sales Associate" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Store Manager" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Keep Current Role (" << currentUser->getRoleString() << ")" << UI::COLOR_RESET << std::endl;
                
                int roleChoice = getIntInput("Role (0 to keep current): ", 0, 4);
                UserRole role;
                
                if (roleChoice == 0) {
                    role = currentUser->getRoleEnum();
                } else {
                switch (roleChoice) {
                    case 1: role = UserRole::SUPERADMIN; break;
                    case 2: role = UserRole::ADMIN; break;
                    case 3: role = UserRole::SALES_ASSOCIATE; break;
                    case 4: role = UserRole::STORE_MANAGER; break;
                        default: role = currentUser->getRoleEnum(); break;
                    }
                }
                
                userManager.updateUser(userId, email, fullName, role);
                Utils::pause();
                break;
            }
            
            case 4: {
                Utils::clearScreen();
                // Display all users first
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Delete User (Permanent) ===");
                UI::printWarning("WARNING: This will PERMANENTLY DELETE the user and ALL related data!");
                UI::printWarning("This includes:");
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_RED << "  - All sales records by this user" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_RED << "  - All inventory transactions by this user" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_RED << "  - All activity logs by this user" << UI::COLOR_RESET << std::endl;
                UI::printWarning("This action CANNOT be undone!");
                UI::printInfo("Consider using option 6 (Activate/Deactivate) instead for safer soft delete.");
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID to DELETE: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int userId = getUserIdFromSequential(users, sequentialNum);
                if (userId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                std::string confirm1 = getInput("Type 'DELETE' to confirm permanent deletion: ");
                if (confirm1 != "DELETE") {
                    UI::printInfo("Operation cancelled. You must type 'DELETE' exactly.");
                    Utils::pause();
                    break;
                }
                
                std::string confirm2 = getInput("Are you absolutely sure? (yes/no): ");
                if (Utils::toLowerCase(confirm2) == "yes") {
                    if (userManager.hardDeleteUser(userId)) {
                        // Refresh display after successful deletion
                        Utils::clearScreen();
                        UI::printSuccess("User deleted successfully!");
                        std::cout << "\n";
                        auto updatedUsers = userManager.getAllUsers();
                        userManager.displayUsers(updatedUsers);
                    }
                } else {
                    UI::printInfo("Operation cancelled.");
                }
                Utils::pause();
                break;
            }
            
            case 5: {
                Utils::clearScreen();
                // Display all users first
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Reset User Password ===");
                UI::printWarning("SECURITY: You must enter the TARGET USER's current password to reset it");
                UI::printTip("Even as an admin, you need the account owner's current password for security");
                std::cout << "\n";
                
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int userId = getUserIdFromSequential(users, sequentialNum);
                if (userId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                // Get target user info
                auto targetUser = userManager.getUserById(userId);
                if (!targetUser) {
                    UI::printError("User not found!");
                    Utils::pause();
                    break;
                }
                
                std::cout << "\n";
                UI::printSectionTitle("=== Security Verification ===");
                UI::printInfo("Target User: " + targetUser->getUsername() + " (" + targetUser->getFullName() + ")");
                UI::printWarning("SECURITY: You must enter the TARGET USER's current password to reset it");
                UI::printTip("This ensures only authorized personnel with the account password can reset it");
                std::cout << std::string(UI::getLeftPadding(30)) << UI::COLOR_BRIGHT_YELLOW << "Target User's Current Password: " << UI::COLOR_RESET;
                std::string targetUserPassword = Utils::getPasswordInput();
                std::cout << std::endl;
                
                // Get target user's password hash from database
                std::string targetUserHash = userManager.getUserPasswordHash(userId);
                if (targetUserHash.empty()) {
                    UI::printError("Failed to retrieve user's password information. Password reset cancelled.");
                    Utils::pause();
                    break;
                }
                
                // Verify target user's current password
                AuthManager authManager;
                if (!authManager.verifyPassword(targetUserPassword, targetUserHash)) {
                    UI::printError("The target user's current password is incorrect. Password reset cancelled.");
                    UI::printWarning("You must know the account's current password to reset it.");
                    Utils::pause();
                    break;
                }
                
                std::cout << "\n";
                UI::printSectionTitle("=== Password Requirements ===");
                UI::printInfo("  - Minimum 8 characters");
                UI::printInfo("  - At least 1 uppercase letter (A-Z)");
                UI::printInfo("  - At least 1 lowercase letter (a-z)");
                UI::printInfo("  - At least 1 number (0-9)");
                UI::printInfo("  - At least 1 special character (!@#$%^&*)");
                UI::printTip("Example: NewPass123!");
                std::cout << "\n";
                
                UI::printSectionTitle("=== Set New Password ===");
                std::cout << std::string(UI::getLeftPadding(30)) << UI::COLOR_BRIGHT_YELLOW << "New Password: " << UI::COLOR_RESET;
                std::string newPassword = Utils::getPasswordInput();
                std::cout << std::endl;
                
                std::cout << "\n";
                UI::printCentered("Re-enter new password to confirm", UI::COLOR_BRIGHT_YELLOW);
                std::cout << std::string(UI::getLeftPadding(30)) << UI::COLOR_BRIGHT_YELLOW << "Confirm Password: " << UI::COLOR_RESET;
                std::string confirmPassword = Utils::getPasswordInput();
                std::cout << std::endl;
                
                if (newPassword != confirmPassword) {
                    UI::printError("Passwords don't match! Password reset cancelled.");
                    UI::printTip("Make sure you type the exact same password twice.");
                    Utils::pause();
                    break;
                }
                
                if (newPassword.empty()) {
                    UI::printError("Password cannot be empty. Password reset cancelled.");
                    Utils::pause();
                    break;
                }
                
                userManager.resetPassword(userId, newPassword);
                Utils::pause();
                break;
            }
            
            case 6: {
                Utils::clearScreen();
                // Display all users first
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                std::cout << "\n";
                
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int userId = getUserIdFromSequential(users, sequentialNum);
                if (userId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                UI::printSectionTitle("=== Select Action ===");
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. [OK] Activate Account" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. [X] Deactivate Account" << UI::COLOR_RESET << std::endl;
                
                int action = getIntInput("Action: ", 1, 2);
                bool activate = (action == 1);
                
                std::string confirm = getInput("Are you sure? (yes/no): ");
                if (Utils::toLowerCase(confirm) == "yes") {
                    if (userManager.toggleUserStatus(userId, activate)) {
                        // Refresh display after successful status change
                        Utils::clearScreen();
                        UI::printSuccess("User " + std::string(activate ? "activated" : "deactivated") + " successfully!");
                        std::cout << "\n";
                        auto updatedUsers = userManager.getAllUsers();
                        userManager.displayUsers(updatedUsers);
                    }
                }
                Utils::pause();
                break;
            }
            
            case 7: {
                Utils::clearScreen();
                // Display all users first
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                std::cout << "\n";
                
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int userId = getUserIdFromSequential(users, sequentialNum);
                if (userId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                std::string confirm = getInput("Clear all failed login attempts and unlock? (yes/no): ");
                if (Utils::toLowerCase(confirm) == "yes") {
                    userManager.unlockUserAccount(userId);
                }
                Utils::pause();
                break;
            }
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error in user management: " << e.what() << std::endl;
        Utils::pause();
    } catch (...) {
        std::cerr << "Unknown error in user management" << std::endl;
        Utils::pause();
    }
}

void MenuHandlers::handleInventoryManagement(InventoryManager& invManager, AuthManager* authManager) {
    try {
        Utils::clearScreen();
        UI::printHeader("INVENTORY MANAGEMENT", 60);
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. View All Products" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Add New Product" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Update Product" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Search Products" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. Restock Product" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "6. Adjust Stock" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "7. View Low Stock Products" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Main Menu" << UI::COLOR_RESET << std::endl;
        UI::printLine('=', 60);
        
        int choice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 7);
        
        // Update activity on choice
        if (authManager) {
            authManager->updateLastActivity();
        }
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                Utils::clearScreen();
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                Utils::pause();
                break;
            }
            
            case 2: {
                Utils::clearScreen();
                UI::printHeader("ADD NEW PRODUCT", 60);
                
                // Show existing products first to help avoid duplicate barcodes
                UI::printSectionTitle("=== Existing Products (for reference) ===");
                auto existingProducts = invManager.getAllProducts();
                invManager.displayProducts(existingProducts);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Add New Product ===");
                UI::printInfo("Enter 0 at any prompt to cancel");
                UI::printTip("Check the list above to avoid duplicate barcodes");
                
                // Show available categories first
                invManager.displayCategories();
                std::cout << std::endl;
                
                std::string barcode = getInput("Barcode (or 0 to cancel): ");
                if (barcode == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                std::string name = getInput("Product Name (or 0 to cancel): ");
                if (name == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                // Validate length (1-100 characters)
                if (!Utils::isValidLength(name, 1, 100)) {
                    UI::printError("Product name must be 1-100 characters long");
                    Utils::pause();
                    break;
                }
                
                std::string description = getInput("Description: ");
                // Validate length (0-500 characters, optional)
                if (!description.empty() && !Utils::isValidLength(description, 0, 500)) {
                    UI::printError("Description must be 0-500 characters long");
                    Utils::pause();
                    break;
                }
                int categoryId = getIntInput("Category ID (or 0 to cancel): ", 0);
                if (categoryId == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                double price = getDoubleInput("Price: ");
                double cost = getDoubleInput("Cost: ");
                int stock = getIntInput("Initial Stock: ", 0);
                int reorderLevel = getIntInput("Reorder Level: ", 0);
                
                // Supplier selection with common DIOR suppliers
                std::string supplier = selectSupplier();
                if (supplier == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                invManager.addProduct(barcode, name, description, categoryId,
                                     price, cost, stock, reorderLevel, supplier);
                Utils::pause();
                break;
            }
            
            case 3: {
                Utils::clearScreen();
                // Display all products first
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Update Product ===");
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int productId = getProductIdFromSequential(products, sequentialNum);
                if (productId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                // Get current product data to display
                auto currentProduct = invManager.getProductById(productId);
                if (!currentProduct) {
                    UI::printError("Product not found!");
                    Utils::pause();
                    break;
                }
                
                std::cout << "\n";
                currentProduct->display();
                std::cout << "\n";
                
                UI::printSectionTitle("=== Update Product Information ===");
                UI::printInfo("Press Enter to keep current value (or 0 to cancel)");
                
                // Show available categories
                invManager.displayCategories();
                std::cout << std::endl;
                
                std::string name = getInput("Product Name [" + currentProduct->getProductName() + "] (or 0 to cancel): ");
                if (name == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                if (name.empty()) name = currentProduct->getProductName();
                
                std::string description = getInput("Description [" + currentProduct->getDescription() + "]: ");
                if (description.empty()) description = currentProduct->getDescription();
                
                std::string categoryPrompt = "Category ID [" + std::to_string(currentProduct->getCategoryId()) + "] (or 0 to cancel): ";
                int categoryId = getIntInput(categoryPrompt, 0);
                if (categoryId == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                if (categoryId == -1) categoryId = currentProduct->getCategoryId();
                
                std::string pricePrompt = "Price [" + Utils::formatCurrency(currentProduct->getPrice()) + "] (or 0 to cancel): ";
                double price = getDoubleInput(pricePrompt, 0.0);
                if (price == 0.0 && currentProduct->getPrice() != 0.0) {
                    // User might have entered 0 to cancel, but also might want to set price to 0
                    std::string confirm = getInput("Set price to $0.00? (yes/no): ");
                    if (Utils::toLowerCase(confirm) != "yes") {
                        UI::printInfo("Operation cancelled.");
                        Utils::pause();
                        break;
                    }
                } else if (price == 0.0) {
                    price = currentProduct->getPrice();
                }
                
                std::string costPrompt = "Cost [" + Utils::formatCurrency(currentProduct->getCost()) + "]: ";
                double cost = getDoubleInput(costPrompt, 0.0);
                if (cost == 0.0) cost = currentProduct->getCost();
                
                std::string reorderPrompt = "Reorder Level [" + std::to_string(currentProduct->getReorderLevel()) + "]: ";
                int reorderLevel = getIntInput(reorderPrompt, 0);
                if (reorderLevel == 0 && currentProduct->getReorderLevel() != 0) {
                    reorderLevel = currentProduct->getReorderLevel();
                }
                
                // Supplier selection with common DIOR suppliers
                std::string supplierPrompt = "Supplier [" + currentProduct->getSupplier() + "] (or 0 to cancel): ";
                UI::printInfo("Enter supplier name or 0 to select from list");
                std::string supplier = getInput(supplierPrompt);
                if (supplier == "0") {
                    supplier = selectSupplier();
                    if (supplier == "0") {
                        UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                }
                if (supplier.empty()) supplier = currentProduct->getSupplier();
                
                invManager.updateProduct(productId, name, description, categoryId,
                                        price, cost, reorderLevel, supplier);
                Utils::pause();
                break;
            }
            
            case 4: {
                Utils::clearScreen();
                UI::printHeader("SEARCH PRODUCTS", 60);
                
                // Show all products first for reference
                UI::printSectionTitle("=== All Products (for reference) ===");
                auto allProducts = invManager.getAllProducts();
                invManager.displayProducts(allProducts);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Search Products ===");
                UI::printInfo("Search by product name or barcode");
                UI::printTip("You can also browse the list above and use View option");
                std::string searchTerm = getInput("Search (name or barcode, or 0 to cancel): ");
                if (searchTerm == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                auto products = invManager.searchProducts(searchTerm);
                invManager.displayProducts(products);
                Utils::pause();
                break;
            }
            
            case 5: {
                Utils::clearScreen();
                // Display all products first
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                std::cout << "\n";
                
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int productId = getProductIdFromSequential(products, sequentialNum);
                if (productId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                int quantity = getIntInput("Quantity to add: ", 1);
                std::string notes = getInput("Notes: ");
                
                invManager.restockProduct(productId, quantity, notes);
                Utils::pause();
                break;
            }
            
            case 6: {
                Utils::clearScreen();
                // Display all products first
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                std::cout << "\n";
                
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int productId = getProductIdFromSequential(products, sequentialNum);
                if (productId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                int newQuantity = getIntInput("New Stock Quantity: ", 0);
                std::string notes = getInput("Notes: ");
                
                invManager.adjustStock(productId, newQuantity, notes);
                Utils::pause();
                break;
            }
            
            case 7: {
                Utils::clearScreen();
                auto products = invManager.getLowStockProducts();
                invManager.displayProducts(products);
                Utils::pause();
                break;
            }
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error in inventory management: " << e.what() << std::endl;
        Utils::pause();
    } catch (...) {
        std::cerr << "Unknown error in inventory management" << std::endl;
        Utils::pause();
    }
}

void MenuHandlers::handleCustomerManagement(CustomerManager& customerManager, AuthManager* authManager) {
    try {
        Utils::clearScreen();
        UI::printHeader("CUSTOMER MANAGEMENT", 60);
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. View All Customers" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Search Customer" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Add New Customer" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Update Customer" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. View Customer Details & History" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "6. Add Customer Remark/Note" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "7. View by Segment (VIP, Premium, etc.)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "8. View Segment Statistics" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "9. Customers Needing Attention" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Main Menu" << UI::COLOR_RESET << std::endl;
        UI::printLine('=', 60);
        
        int choice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 9);
        
        // Update activity on choice
        if (authManager) {
            authManager->updateLastActivity();
        }
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                Utils::clearScreen();
                auto customers = customerManager.getAllCustomers();
                customerManager.displayCustomers(customers);
                Utils::pause();
                break;
            }
            
            case 2: {
                Utils::clearScreen();
                UI::printHeader("SEARCH CUSTOMER", 60);
                
                // Show all customers first for reference
                UI::printSectionTitle("=== All Customers (for reference) ===");
                auto allCustomers = customerManager.getAllCustomers();
                customerManager.displayCustomers(allCustomers);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Search Customer ===");
                UI::printInfo("Search by name, email, or phone number");
                UI::printTip("You can also browse the list above and use View option");
                std::string searchTerm = getInput("Search (name/email/phone or 0 to cancel): ");
                if (searchTerm == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                auto customers = customerManager.searchCustomers(searchTerm);
                customerManager.displayCustomers(customers);
                Utils::pause();
                break;
            }
            
            case 3: {
                Utils::clearScreen();
                UI::printHeader("ADD NEW CUSTOMER", 60);
                
                // Show existing customers first to help avoid duplicates
                UI::printSectionTitle("=== Existing Customers (for reference) ===");
                auto existingCustomers = customerManager.getAllCustomers();
                customerManager.displayCustomers(existingCustomers);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Add New Customer ===");
                UI::printInfo("Enter 0 to cancel");
                UI::printTip("Check the list above to avoid duplicate emails");
                
                std::string name = getInput("Full Name (or 0 to cancel): ");
                if (name == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                // Validate length (1-100 characters)
                if (!Utils::isValidLength(name, 1, 100)) {
                    UI::printError("Full name must be 1-100 characters long");
                    Utils::pause();
                    break;
                }
                
                std::string email = getInput("Email (or 0 to cancel): ");
                if (email == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                std::string phone = getInput("Phone (optional): ");
                std::string remarks = getInput("Initial Remarks (optional): ");
                
                if (customerManager.createCustomer(name, email, phone, remarks)) {
                    UI::printSuccess("Customer created successfully!");
                } else {
                    UI::printError("Failed to create customer!");
                }
                UI::printInfo("Note: Customer starts as 'New' and will auto-update to VIP/Premium/Regular based on spending!");
                Utils::pause();
                break;
            }
            
            case 4: {
                Utils::clearScreen();
                // Display all customers first
                auto customers = customerManager.getAllCustomers();
                customerManager.displayCustomers(customers);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Update Customer ===");
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int customerId = getCustomerIdFromSequential(customers, sequentialNum);
                if (customerId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                auto customer = customerManager.getCustomer(customerId);
                if (!customer) {
                    UI::printError("Customer not found!");
                    Utils::pause();
                    break;
                }
                
                std::cout << "\n";
                customer->display();
                std::cout << "\n";
                
                UI::printSectionTitle("=== Update Customer Information ===");
                UI::printInfo("Press Enter to keep current value");
                
                std::string name = getInput("Full Name [" + customer->name + "]: ");
                if (name.empty()) name = customer->name;
                
                std::string email = getInput("Email [" + customer->email + "]: ");
                if (email.empty()) email = customer->email;
                
                std::string phone = getInput("Phone [" + customer->phone + "]: ");
                if (phone.empty()) phone = customer->phone;
                
                std::string remarks = getInput("Remarks [current: " + customer->remarks.substr(0, 30) + "...]: ");
                if (remarks.empty()) remarks = customer->remarks;
                
                customerManager.updateCustomer(customerId, name, email, phone, remarks);
                Utils::pause();
                break;
            }
            
            case 5: {
                Utils::clearScreen();
                // Display all customers first
                auto customers = customerManager.getAllCustomers();
                customerManager.displayCustomers(customers);
                std::cout << "\n";
                
                UI::printSectionTitle("=== View Customer Details & History ===");
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int customerId = getCustomerIdFromSequential(customers, sequentialNum);
                if (customerId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                customerManager.viewCustomerPurchaseHistory(customerId);
                Utils::pause();
                break;
            }
            
            case 6: {
                Utils::clearScreen();
                // Display all customers first
                auto customers = customerManager.getAllCustomers();
                customerManager.displayCustomers(customers);
                std::cout << "\n";
                
                UI::printSectionTitle("=== Add Customer Remark/Note ===");
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int customerId = getCustomerIdFromSequential(customers, sequentialNum);
                if (customerId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                auto customer = customerManager.getCustomer(customerId);
                if (!customer) {
                    UI::printError("Customer not found!");
                    Utils::pause();
                    break;
                }
                
                std::cout << "\n";
                customer->display();
                std::cout << "\n";
                
                std::string remark = getInput("Enter new remark/note: ");
                if (!remark.empty()) {
                    customerManager.addCustomerRemark(customerId, remark);
                    UI::printSuccess("Remark added! This will be saved with timestamp.");
                }
                Utils::pause();
                break;
            }
            
            case 7: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Select Segment ===");
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. VIP (Top customers $20,000+)" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Premium (Good customers $5,000+)" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Regular (Standard customers $500+)" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. New (First-time buyers)" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. At-Risk (Inactive 90+ days)" << UI::COLOR_RESET << std::endl;
                
                int segChoice = getIntInput("Choice: ", 1, 5);
                
                CustomerSegment seg;
                switch(segChoice) {
                    case 1: seg = CustomerSegment::VIP; break;
                    case 2: seg = CustomerSegment::PREMIUM; break;
                    case 3: seg = CustomerSegment::REGULAR; break;
                    case 4: seg = CustomerSegment::NEW; break;
                    case 5: seg = CustomerSegment::AT_RISK; break;
                    default: seg = CustomerSegment::NEW; break;
                }
                
                auto customers = customerManager.getCustomersBySegment(seg);
                customerManager.displayCustomers(customers);
                Utils::pause();
                break;
            }
            
            case 8: {
                Utils::clearScreen();
                customerManager.displaySegmentStatistics();
                Utils::pause();
                break;
            }
            
            case 9: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Customers Needing Attention ===");
                UI::printInfo("Showing At-Risk customers and New customers without 2nd purchase:");
                std::cout << "\n";
                auto customers = customerManager.getCustomersNeedingAttention();
                customerManager.displayCustomers(customers);
                
                if (!customers.empty()) {
                    std::cout << "\n";
                    UI::printInfo("Recommended Actions:");
                    std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_YELLOW << "  - At-Risk customers: Send win-back offer" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(30) << UI::COLOR_BRIGHT_YELLOW << "  - New customers: Send 2nd purchase coupon" << UI::COLOR_RESET << std::endl;
                }
                Utils::pause();
                break;
            }
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error in customer management: " << e.what() << std::endl;
        Utils::pause();
    } catch (...) {
        std::cerr << "Unknown error in customer management" << std::endl;
        Utils::pause();
    }
}

void MenuHandlers::handleSalesProcessing(SalesModule& salesModule, User* currentUser, AuthManager* authManager) {
    // Loop to keep user in sales processing until they choose to exit
    bool continueSales = true;
    
    while (continueSales) {
        try {
            // Check session timeout in nested loop
            if (authManager && authManager->checkSessionTimeout()) {
                return; // Session expired, return to main menu
            }
            
            // Update activity time on each loop iteration
            if (authManager) {
                authManager->updateLastActivity();
            }
            
            Utils::clearScreen();
            UI::printHeader("SALES PROCESSING", 60);
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Add Item to Cart (by Barcode)" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Add Item to Cart (by ID)" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. View Cart" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Update Item Quantity" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. Remove Item from Cart" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "6. Apply Discount" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "7. Manage Coupons" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "8. Checkout" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "9. Clear Cart" << UI::COLOR_RESET << std::endl;
            std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Main Menu" << UI::COLOR_RESET << std::endl;
            // Boxed separator to match header style
            std::string separatorLine(58, '=');
            std::cout << UI::getLeftPadding(60) << UI::COLOR_BRIGHT_CYAN << "+" << separatorLine << "+" << UI::COLOR_RESET << std::endl;
            
            int choice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 9);
            
            // Update activity on choice
            if (authManager) {
                authManager->updateLastActivity();
            }
            
            switch (choice) {
                case 0:
                    continueSales = false;
                    break;
                
            case 1: {
                // IMPROVED UX: Show products first before asking for barcode
                Utils::clearScreen();
                UI::printHeader("BROWSE PRODUCTS", 60);
                InventoryManager invManager(currentUser);
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                
                std::cout << "\n";
                UI::printInfo("Enter barcode from the list above (or scan barcode)");
                UI::printTip("You can scan barcode or type it manually");
                std::string barcode = getInput("Scan/Enter Barcode (or 0 to cancel): ");
                if (barcode == "0") {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                int quantity = getIntInput("Quantity: ", 1, 10000);
                salesModule.addToCart(barcode, quantity);
                Utils::pause();
                break;
            }
            
            case 2: {
                // IMPROVED UX: Show products first before asking for ID
                Utils::clearScreen();
                UI::printHeader("BROWSE PRODUCTS", 60);
                InventoryManager invManager(currentUser);
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                
                UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                int sequentialNum = getIntInput("Enter ID: ", 0);
                
                if (sequentialNum == 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                int productId = getProductIdFromSequential(products, sequentialNum);
                if (productId == -1) {
                    UI::printError("Invalid selection. Please enter a valid ID from the list.");
                    Utils::pause();
                    break;
                }
                
                int quantity = getIntInput("Quantity: ", 1, 10000);
                salesModule.addToCartById(productId, quantity);
                Utils::pause();
                break;
            }
            
            case 3: {
                Utils::clearScreen();
                salesModule.displayCart();
                Utils::pause();
                break;
            }
                
            case 4: {
                Utils::clearScreen();
                UI::printHeader("UPDATE ITEM QUANTITY", 60);
                salesModule.displayCart();
                std::cout << "\n";
                UI::printInfo("Enter item number from the cart above (or 0 to cancel)");
                int index = getIntInput("Item number: ", 0) - 1;
                if (index < 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                int quantity = getIntInput("New quantity (0 to remove item): ", 0, 10000);
                salesModule.updateCartItemQuantity(index, quantity);
                Utils::pause();
                break;
            }
            
            case 5: {
                Utils::clearScreen();
                UI::printHeader("REMOVE ITEM FROM CART", 60);
                salesModule.displayCart();
                std::cout << "\n";
                UI::printInfo("Enter item number from the cart above (or 0 to cancel)");
                int index = getIntInput("Item number to remove: ", 0) - 1;
                if (index < 0) {
                    UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                salesModule.removeFromCart(index);
                Utils::pause();
                break;
            }
            
            case 6: {
                // Apply Discount Sub-menu (combines percentage, fixed, and coupon)
                bool continueDiscountMenu = true;
                while (continueDiscountMenu) {
                    Utils::clearScreen();
                    UI::printHeader("APPLY DISCOUNT", 60);
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Percentage Discount" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Fixed Amount Discount" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Apply Coupon/Voucher" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Sales Menu" << UI::COLOR_RESET << std::endl;
                    // Boxed separator to match header style
                    std::string separatorLine(58, '=');
                    std::cout << UI::getLeftPadding(60) << UI::COLOR_BRIGHT_CYAN << "+" << separatorLine << "+" << UI::COLOR_RESET << std::endl;
                    
                    int discountChoice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 3);
                    
                    switch (discountChoice) {
                        case 0:
                            continueDiscountMenu = false;
                            break;
                            
                        case 1: {
                            Utils::clearScreen();
                            UI::printHeader("APPLY PERCENTAGE DISCOUNT", 60);
                            salesModule.displayCart();
                            std::cout << "\n";
                            UI::printInfo("Enter discount percentage (0-100)");
                            UI::printTip("Example: 10 for 10% discount");
                            double percentage = getDoubleInput("Discount Percentage (or 0 to cancel): ", 0.0, 100.0);
                            if (percentage == 0.0) {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            salesModule.applyPercentageDiscount(percentage);
                            salesModule.displayCart();
                            Utils::pause();
                            break;
                        }
                        
                        case 2: {
                            Utils::clearScreen();
                            UI::printHeader("APPLY FIXED AMOUNT DISCOUNT", 60);
                            salesModule.displayCart();
                            std::cout << "\n";
                            UI::printInfo("Enter fixed discount amount");
                            UI::printTip("Example: 50.00 for $50 discount");
                            double amount = getDoubleInput("Discount Amount (or 0 to cancel): ", 0.0);
                            if (amount == 0.0) {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            salesModule.applyFixedDiscount(amount);
                            salesModule.displayCart();
                            Utils::pause();
                            break;
                        }
            
                        case 3: {
                            Utils::clearScreen();
                UI::printSectionTitle("=== Apply Coupon/Voucher ===");
                UI::printInfo("Enter 0 to cancel");
                
                // Show available coupons first
                salesModule.displayAvailableCoupons();
                std::cout << std::endl;
                
                std::string couponCode = getInput("Coupon Code (or 0 to cancel): ");
                if (couponCode == "0") {
                                UI::printInfo("Operation cancelled.");
                    Utils::pause();
                    break;
                }
                
                salesModule.applyCoupon(couponCode);
                salesModule.displayCart();
                Utils::pause();
                            break;
                        }
                    }
                }
                break;
            }
            
            case 7: {
                // Coupon Management Sub-menu (Create/View only, Apply moved to Discount menu)
                bool continueCouponMenu = true;
                while (continueCouponMenu) {
                    Utils::clearScreen();
                    UI::printHeader("COUPON MANAGEMENT", 60);
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Create Coupon" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. View All Coupons" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. View Active Coupons" << UI::COLOR_RESET << std::endl;
                    std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Sales Menu" << UI::COLOR_RESET << std::endl;
                    // Boxed separator to match header style
                    std::string separatorLine(58, '=');
                    std::cout << UI::getLeftPadding(60) << UI::COLOR_BRIGHT_CYAN << "+" << separatorLine << "+" << UI::COLOR_RESET << std::endl;
                    
                    int couponChoice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 3);
                    
                    CouponManager couponManager(currentUser);
                    
                    switch (couponChoice) {
                        case 0:
                            continueCouponMenu = false;
                            break;
                            
                        case 1: {
                            Utils::clearScreen();
                            UI::printHeader("CREATE NEW COUPON", 60);
                            
                            // Show existing coupons first to help avoid duplicates
                            UI::printSectionTitle("=== Existing Coupons (for reference) ===");
                            couponManager.viewCoupons();
                            std::cout << "\n";
                            
                            UI::printSectionTitle("=== Create New Coupon ===");
                            UI::printInfo("Enter 0 at any prompt to cancel");
                            UI::printTip("Check the list above to avoid duplicate coupon codes");
                            
                            std::string couponCode = getInput("Coupon Code: ");
                            if (couponCode == "0") {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            // Format validation is done in CouponManager, but check length here too
                            if (!Utils::isValidLength(couponCode, 3, 20)) {
                                UI::printError("Coupon code must be 3-20 characters long");
                                Utils::pause();
                                break;
                            }
                            
                            std::string description = getInput("Description: ");
                            if (description == "0") {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            // Validate length (0-500 characters, optional)
                            if (!description.empty() && !Utils::isValidLength(description, 0, 500)) {
                                UI::printError("Description must be 0-500 characters long");
                                Utils::pause();
                                break;
                            }
                            
                            UI::printInfo("Discount Type: 1. Percentage  2. Fixed Amount");
                            int discType = getIntInput("Select type: ", 1, 2);
                            if (discType == 0) {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            
                            std::string discountType = (discType == 1) ? "PERCENTAGE" : "FIXED";
                            
                            double discountValue = getDoubleInput("Discount Value: ", 0.01);
                            if (discountValue == 0) {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            
                            double minPurchase = getDoubleInput("Minimum Purchase (0 for none): ", 0.0);
                            double maxDiscount = 0.0;
                            if (discountType == "PERCENTAGE") {
                                maxDiscount = getDoubleInput("Maximum Discount Amount (0 for no limit): ", 0.0);
                            }
                            
                            std::string validFrom = getInput("Valid From (YYYY-MM-DD): ");
                            if (validFrom == "0") {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            if (!Utils::isValidDate(validFrom)) {
                                UI::printError("Invalid date format. Please use YYYY-MM-DD");
                                UI::printTip("Example: 2025-01-15 for January 15, 2025");
                                Utils::pause();
                                break;
                            }
                            
                            std::string validUntil = getInput("Valid Until (YYYY-MM-DD): ");
                            if (validUntil == "0") {
                                UI::printInfo("Operation cancelled.");
                                Utils::pause();
                                break;
                            }
                            if (!Utils::isValidDate(validUntil)) {
                                UI::printError("Invalid date format. Please use YYYY-MM-DD");
                                UI::printTip("Example: 2025-12-31 for December 31, 2025");
                                Utils::pause();
                                break;
                            }
                            
                            int usageLimit = getIntInput("Usage Limit (0 for unlimited): ", 0);
                            
                            couponManager.createCoupon(couponCode, description, discountType, discountValue,
                                                      minPurchase, maxDiscount, validFrom, validUntil, usageLimit);
                            Utils::pause();
                            break;
                        }
                        
                        case 2: {
                            Utils::clearScreen();
                            couponManager.viewCoupons();
                            Utils::pause();
                            break;
                        }
                        
                        case 3: {
                            Utils::clearScreen();
                            couponManager.viewActiveCoupons();
                            Utils::pause();
                            break;
                        }
                    }
                }
                break;
            }
            
            case 8: {
                Utils::clearScreen();
                salesModule.displayCart();
                
                if (salesModule.getTotal() <= 0) {
                    UI::printError("Cart is empty or invalid");
                    Utils::pause();
                    break;
                }
                
                // CUSTOMER SELECTION - IMPROVED UX
                UI::printHeader("SELECT CUSTOMER", 60);
                UI::printTip("Link customers to track loyalty points!");
                UI::printLine('=', 60);
                UI::printCentered("1. Existing Customer (Browse & Select)");
                UI::printCentered("   - Earn loyalty points");
                UI::printCentered("   - Track purchase history");
                std::cout << "\n";
                UI::printCentered("2. New Customer (Quick Add)");
                UI::printCentered("   - Create customer account");
                UI::printCentered("   - Start earning points immediately");
                std::cout << "\n";
                UI::printCentered("3. Walk-in Member (Quick Register)");
                UI::printCentered("   - Customer wants loyalty points");
                UI::printCentered("   - Capture basic info (name, phone, email)");
                UI::printCentered("   - Earn points from this purchase");
                std::cout << "\n";
                UI::printCentered("4. Walk-in Guest (Anonymous)");
                UI::printCentered("   - No customer record needed");
                UI::printCentered("   - No points earned");
                UI::printCentered("   - Faster checkout");
                UI::printLine('=', 60);
                
                int customerChoice = getIntInput("Select option: ", 1, 4);
                int customerId = 0;  // 0 for walk-in guest
                
                if (customerChoice == 1) {
                    // EXISTING CUSTOMER - ALWAYS SHOW LIST FIRST
                    Utils::clearScreen();
                    UI::printHeader("CUSTOMER LIST", 60);
                    CustomerManager tempCM(currentUser);
                    auto customers = tempCM.getAllCustomers();
                    tempCM.displayCustomers(customers);
                    
                UI::printInfo("Enter ID number from the list above (or 0 to cancel and use walk-in)");
                    int sequentialNum = getIntInput("Enter ID: ", 0);
                    
                    if (sequentialNum > 0) {
                        customerId = getCustomerIdFromSequential(customers, sequentialNum);
                        if (customerId == -1) {
                            UI::printError("Invalid selection. Using walk-in instead.");
                            customerId = 0;
                        } else {
                        // Verify customer exists
                        try {
                            Database* db = Database::getInstance();
                            auto pstmt = db->prepareStatement("SELECT customer_id, name FROM customers WHERE customer_id = ? AND is_active = TRUE");
                            pstmt->setInt(1, customerId);
                            auto res = pstmt->executeQuery();
                            if (res && res->next()) {
                                    UI::printSuccess("Customer selected: " + res->getString("name"));
                            } else {
                                    UI::printError("Customer not found. Using walk-in instead.");
                                customerId = 0;
                            }
                        } catch (...) {
                            std::cerr << "Error verifying customer" << std::endl;
                            customerId = 0;
                            }
                        }
                    }
                    
                } else if (customerChoice == 2) {
                    // NEW CUSTOMER (Quick Add)
                    Utils::clearScreen();
                    UI::printLine('-', 40);
                    UI::printCentered("QUICK ADD NEW CUSTOMER");
                    UI::printLine('-', 40);
                    std::string name = getInput("Customer Name: ");
                    std::string phone = getInput("Phone Number: ");
                    std::string email = getInput("Email (optional, press Enter to skip): ");
                    
                    CustomerManager tempCM(currentUser);
                    if (tempCM.createCustomer(name, email.empty() ? "no-email@unknown.com" : email, phone, "")) {
                        // Get the customer ID after creation
                        auto customers = tempCM.searchCustomers(email.empty() ? name : email);
                        if (!customers.empty()) {
                            customerId = customers[0].getCustomerId();  // customers[0] is Customer object, not pointer
                            UI::printSuccess("New customer added successfully! ID: " + std::to_string(customerId));
                            UI::printSuccess("Customer will earn loyalty points from this purchase!");
                        } else {
                            customerId = 0;
                        }
                    } else {
                        UI::printError("Failed to add customer. Proceeding as walk-in guest.");
                        customerId = 0;
                    }
                    
                } else if (customerChoice == 3) {
                    // WALK-IN MEMBER (Quick Register)
                    Utils::clearScreen();
                    UI::printLine('-', 40);
                    UI::printCentered("WALK-IN MEMBER REGISTRATION");
                    UI::printLine('-', 40);
                    UI::printInfo("Capture customer info to track loyalty points");
                    std::cout << std::endl;
                    
                    std::string name = getInput("Customer Name: ");
                    if (name.empty()) {
                        UI::printError("Name is required. Proceeding as walk-in guest.");
                        customerId = 0;
                    } else {
                        std::string phone = getInput("Phone Number: ");
                        std::string email = getInput("Email (optional, press Enter to skip): ");
                        
                        // Generate unique email if not provided
                        std::string finalEmail = email;
                        if (email.empty()) {
                            // Generate unique email using timestamp
                            std::time_t now = std::time(nullptr);
                            finalEmail = "walkin_" + std::to_string(now) + "@guest.com";
                        }
                        
                        CustomerManager tempCM(currentUser);
                        if (tempCM.createCustomer(name, finalEmail, phone, "Walk-in member")) {
                            // Get the customer ID after creation
                            auto customers = tempCM.searchCustomers(finalEmail.empty() ? name : finalEmail);
                            if (!customers.empty()) {
                                customerId = customers[0].getCustomerId();  // customers[0] is Customer object, not pointer
                                std::cout << "\n";
                                UI::printSuccess("Walk-in member registered successfully! ID: " + std::to_string(customerId));
                                UI::printSuccess("Customer will earn loyalty points from this purchase!");
                                UI::printSuccess("They can return and provide ID: " + std::to_string(customerId) + " for future purchases");
                            } else {
                                customerId = 0;
                            }
                        } else {
                            UI::printError("Failed to register walk-in member. Proceeding as guest.");
                            customerId = 0;
                        }
                    }
                    
                } else {
                    // WALK-IN GUEST (Anonymous)
                    Utils::clearScreen();
                    UI::printLine('-', 40);
                    UI::printCentered("WALK-IN GUEST (ANONYMOUS)");
                    UI::printLine('-', 40);
                    customerId = 0;
                    UI::printSuccess("Proceeding without customer record");
                    UI::printWarning("Note: No loyalty points will be accumulated");
                }
                
                // PAYMENT
                std::cout << "\nPayment Method:" << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Cash" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Card" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Mobile" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Bank Transfer" << UI::COLOR_RESET << std::endl;
                
                int methodChoice = getIntInput("Select: ", 1, 4);
                PaymentMethod method;
                
                switch (methodChoice) {
                    case 1: method = PaymentMethod::CASH; break;
                    case 2: method = PaymentMethod::CARD; break;
                    case 3: method = PaymentMethod::MOBILE; break;
                    case 4: method = PaymentMethod::BANK_TRANSFER; break;
                    default: method = PaymentMethod::CASH; break;
                }
                
                std::cout << "\n";
                double totalAmount = salesModule.getTotal();
                UI::printCentered("========================================");
                UI::printCentered("TOTAL AMOUNT TO PAY: " + Utils::formatCurrency(totalAmount));
                UI::printCentered("========================================");
                std::cout << "\n";
                double payment = getDoubleInput("Payment Amount: ");
                
                if (salesModule.checkout(customerId, method, payment)) {
                    std::cout << "\n"; UI::printSuccess("Transaction completed successfully!");
                    if (customerId > 0) {
                        UI::printSuccess("Customer totals and segment updated automatically!");
                    }
                }
                
                Utils::pause();
                break;
            }
            
            case 9: {
                Utils::clearScreen();
                    salesModule.clearCart();
                    std::cout << "Cart cleared!" << std::endl;
                    Utils::pause();
                    break;
            }
                    
                default:
                    UI::printError("Invalid choice");
                    Utils::pause();
                    break;
            }
            
        } catch (const std::exception& e) {
            std::cerr << "Error in sales processing: " << e.what() << std::endl;
            Utils::pause();
        } catch (...) {
            std::cerr << "Unknown error in sales processing" << std::endl;
            Utils::pause();
        }
    }  // End of while loop
}

void MenuHandlers::handleReporting(ReportingModule& reportingModule, AuthManager* authManager) {
    try {
        Utils::clearScreen();
        UI::printHeader("REPORTING MODULE", 60);
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Sales Summary Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Inventory Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Low Stock Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Employee Performance Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. Daily Sales Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "6. Monthly Sales Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "7. Product Performance Report" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "8. Sales Comparison Report (Month-over-Month)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "9. Business Analytics Dashboard (AI)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Main Menu" << UI::COLOR_RESET << std::endl;
        UI::printLine('=', 60);
        
        int choice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 9);
        
        // Update activity on choice
        if (authManager) {
            authManager->updateLastActivity();
        }
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Sales Summary Report ===");
                UI::printInfo("Enter date range for the report (format: YYYY-MM-DD)");
                UI::printTip("Example: 2025-09-01 for September 1, 2025");
                std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(startDate)) {
                    UI::printError("Invalid start date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-09-01 for September 1, 2025");
                    Utils::pause();
                    break;
                }
                std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(endDate)) {
                    UI::printError("Invalid end date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-09-30 for September 30, 2025");
                    Utils::pause();
                    break;
                }
                reportingModule.generateSalesSummary(startDate, endDate);
                
                // Export option
                std::cout << "\n";
                UI::printInfo("Export this report?");
                int exportChoice = getIntInput("1. Export to CSV  2. Export to Text  0. Skip: ", 0, 2);
                if (exportChoice == 1) {
                    std::string filename = "sales_summary_" + startDate + "_to_" + endDate + ".csv";
                    std::string query = "SELECT DATE(created_at) as sale_date, COUNT(*) as total_sales, "
                                      "SUM(total_amount) as total_revenue, SUM(discount_amount) as total_discounts, "
                                      "SUM(tax_amount) as total_tax, AVG(total_amount) as avg_sale "
                                      "FROM sales WHERE DATE(created_at) BETWEEN '" + startDate + 
                                      "' AND '" + endDate + "' AND sale_status = 'COMPLETED' "
                                      "GROUP BY DATE(created_at) ORDER BY DATE(created_at)";
                    std::vector<std::string> headers = {"Date", "Sales Count", "Total Revenue", "Discounts", "Tax", "Avg Sale"};
                    reportingModule.exportToCSV(query, headers, filename, true);
                } else if (exportChoice == 2) {
                    std::string filename = "sales_summary_" + startDate + "_to_" + endDate + ".txt";
                    reportingModule.exportToText("Sales Summary Report: " + startDate + " to " + endDate, filename);
                }
                
                Utils::pause();
                break;
            }
            
            case 2: {
                Utils::clearScreen();
                reportingModule.generateInventoryReport();
                Utils::pause();
                break;
            }
                
            case 3: {
                Utils::clearScreen();
                reportingModule.generateLowStockReport();
                Utils::pause();
                break;
            }
                
            case 4: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Employee Performance Report ===");
                UI::printInfo("Enter date range for the report (format: YYYY-MM-DD)");
                UI::printTip("Example: 2025-09-01 for September 1, 2025");
                std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(startDate)) {
                    UI::printError("Invalid start date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-09-01 for September 1, 2025");
                    Utils::pause();
                    break;
                }
                std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(endDate)) {
                    UI::printError("Invalid end date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-09-30 for September 30, 2025");
                    Utils::pause();
                    break;
                }
                reportingModule.generateEmployeePerformanceReport(startDate, endDate);
                
                // Export option
                std::cout << "\n";
                UI::printInfo("Export this report?");
                int exportChoice = getIntInput("1. Export to CSV  2. Export to Text  0. Skip: ", 0, 2);
                if (exportChoice == 1) {
                    std::string filename = "employee_performance_" + startDate + "_to_" + endDate + ".csv";
                    std::string query = "SELECT u.user_id, u.full_name, u.role, COUNT(s.sale_id) as total_sales, "
                                      "SUM(s.total_amount) as total_revenue, AVG(s.total_amount) as avg_sale_value "
                                      "FROM users u LEFT JOIN sales s ON u.user_id = s.user_id "
                                      "AND DATE(s.created_at) BETWEEN '" + startDate + "' AND '" + endDate + 
                                      "' AND s.sale_status = 'COMPLETED' "
                                      "WHERE u.role IN ('Sales Associate', 'Store Manager', 'Admin', 'Superadmin') "
                                      "GROUP BY u.user_id, u.username, u.full_name, u.role ORDER BY total_revenue DESC";
                    std::vector<std::string> headers = {"ID", "Name", "Role", "Sales", "Revenue", "Avg Sale"};
                    reportingModule.exportToCSV(query, headers, filename, true);
                } else if (exportChoice == 2) {
                    std::string filename = "employee_performance_" + startDate + "_to_" + endDate + ".txt";
                    reportingModule.exportToText("Employee Performance Report: " + startDate + " to " + endDate, filename);
                }
                
                Utils::pause();
                break;
            }
            
            case 5: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Daily Sales Report ===");
                UI::printInfo("Enter the date for the report (format: YYYY-MM-DD)");
                UI::printTip("Example: 2025-11-15 for November 15, 2025");
                std::string date = getInput("Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(date)) {
                    UI::printError("Invalid date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-11-15 for November 15, 2025");
                    Utils::pause();
                    break;
                }
                reportingModule.generateDailySalesReport(date);
                Utils::pause();
                break;
            }
            
            case 6: {
                Utils::clearScreen();
                int month = getIntInput("Month (1-12): ", 1, 12);
                int year = getIntInput("Year: ", 2000, 2100);
                reportingModule.generateMonthlySalesReport(month, year);
                
                // Export option
                std::cout << "\n";
                UI::printInfo("Export this report?");
                int exportChoice = getIntInput("1. Export to CSV  2. Export to Text  0. Skip: ", 0, 2);
                if (exportChoice == 1) {
                    std::string filename = "monthly_sales_" + std::to_string(year) + 
                                         (month < 10 ? "0" : "") + std::to_string(month) + ".csv";
                    std::string query = "SELECT DAY(created_at) as day, COUNT(*) as total_sales, "
                                      "SUM(total_amount) as daily_revenue FROM sales "
                                      "WHERE MONTH(created_at) = " + std::to_string(month) + 
                                      " AND YEAR(created_at) = " + std::to_string(year) + 
                                      " AND sale_status = 'COMPLETED' "
                                      "GROUP BY DAY(created_at) ORDER BY DAY(created_at)";
                    std::vector<std::string> headers = {"Day", "Sales Count", "Revenue"};
                    reportingModule.exportToCSV(query, headers, filename, true);
                } else if (exportChoice == 2) {
                    std::string filename = "monthly_sales_" + std::to_string(year) + 
                                         (month < 10 ? "0" : "") + std::to_string(month) + ".txt";
                    reportingModule.exportToText("Monthly Sales Report: " + std::to_string(month) + "/" + std::to_string(year), filename);
                }
                
                Utils::pause();
                break;
            }
            
            case 7: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Product Performance Report ===");
                UI::printInfo("Enter date range for the report (format: YYYY-MM-DD)");
                UI::printTip("Example: 2025-09-01 for September 1, 2025");
                std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(startDate)) {
                    UI::printError("Invalid start date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-09-01 for September 1, 2025");
                    Utils::pause();
                    break;
                }
                std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                if (!Utils::isValidDate(endDate)) {
                    UI::printError("Invalid end date format. Please use YYYY-MM-DD");
                    UI::printTip("Example: 2025-09-30 for September 30, 2025");
                    Utils::pause();
                    break;
                }
                reportingModule.generateProductPerformanceReport(startDate, endDate);
                
                // Export option
                std::cout << "\n";
                UI::printInfo("Export this report?");
                int exportChoice = getIntInput("1. Export to CSV  2. Export to Text  0. Skip: ", 0, 2);
                if (exportChoice == 1) {
                    std::string filename = "product_performance_" + startDate + "_to_" + endDate + ".csv";
                    std::string query = "SELECT p.product_name, c.category_name, "
                                      "SUM(si.quantity) as total_sold, SUM(si.total) as total_revenue "
                                      "FROM sale_items si JOIN sales s ON si.sale_id = s.sale_id "
                                      "JOIN products p ON si.product_id = p.product_id "
                                      "LEFT JOIN categories c ON p.category_id = c.category_id "
                                      "WHERE DATE(s.created_at) BETWEEN '" + startDate + "' AND '" + endDate + 
                                      "' AND s.sale_status = 'COMPLETED' "
                                      "GROUP BY p.product_id, p.product_name, c.category_name "
                                      "ORDER BY total_revenue DESC LIMIT 50";
                    // Rank gets added during export
                    std::vector<std::string> headers = {"Product", "Category", "Units Sold", "Revenue"};
                    reportingModule.exportToCSV(query, headers, filename, true);
                } else if (exportChoice == 2) {
                    std::string filename = "product_performance_" + startDate + "_to_" + endDate + ".txt";
                    reportingModule.exportToText("Product Performance Report: " + startDate + " to " + endDate, filename);
                }
                
                Utils::pause();
                break;
            }
            
            case 8: {
                Utils::clearScreen();
                UI::printSectionTitle("=== Sales Comparison Report ===");
                UI::printInfo("Compare current month with previous month");
                int month = getIntInput("Month (1-12): ", 1, 12);
                int year = getIntInput("Year: ", 2000, 2100);
                reportingModule.generateSalesComparisonReport(month, year);
                
                // Export option
                std::cout << "\n";
                UI::printInfo("Export this report?");
                int exportChoice = getIntInput("1. Export to CSV  2. Export to Text  0. Skip: ", 0, 2);
                if (exportChoice == 1) {
                    std::string filename = "sales_comparison_" + std::to_string(year) + 
                                         (month < 10 ? "0" : "") + std::to_string(month) + ".csv";
                    int prevMonth = month - 1;
                    int prevYear = year;
                    if (prevMonth < 1) {
                        prevMonth = 12;
                        prevYear = year - 1;
                    }
                    std::string query = 
                        "SELECT 'Current Month' as period, COUNT(*) as total_sales, "
                        "SUM(total_amount) as total_revenue, AVG(total_amount) as avg_sale, "
                        "SUM(discount_amount) as total_discounts, SUM(tax_amount) as total_tax "
                        "FROM sales WHERE MONTH(created_at) = " + std::to_string(month) + 
                        " AND YEAR(created_at) = " + std::to_string(year) + 
                        " AND sale_status = 'COMPLETED' "
                        "UNION ALL "
                        "SELECT 'Previous Month' as period, COUNT(*) as total_sales, "
                        "SUM(total_amount) as total_revenue, AVG(total_amount) as avg_sale, "
                        "SUM(discount_amount) as total_discounts, SUM(tax_amount) as total_tax "
                        "FROM sales WHERE MONTH(created_at) = " + std::to_string(prevMonth) + 
                        " AND YEAR(created_at) = " + std::to_string(prevYear) + 
                        " AND sale_status = 'COMPLETED'";
                    std::vector<std::string> headers = {"Period", "Total Sales", "Total Revenue", "Avg Sale", "Total Discounts", "Total Tax"};
                    reportingModule.exportToCSV(query, headers, filename, true);
                } else if (exportChoice == 2) {
                    std::string filename = "sales_comparison_" + std::to_string(year) + 
                                         (month < 10 ? "0" : "") + std::to_string(month) + ".txt";
                    reportingModule.exportToText("Sales Comparison Report", filename);
                }
                
                Utils::pause();
                break;
            }
            
            case 9: {
                Utils::clearScreen();
                // Business Analytics Dashboard - AI powered overview
                AIAnalytics aiAnalytics(reportingModule.getCurrentUser());
                
                // Get current date for display
                time_t now = time(0);
                tm ltm_struct;
                tm* ltm;
                #ifdef _WIN32
                    localtime_s(&ltm_struct, &now);
                    ltm = &ltm_struct;
                #else
                    ltm = localtime(&now);
                #endif
                char dateBuffer[20];
                strftime(dateBuffer, sizeof(dateBuffer), "%Y-%m-%d", ltm);
                std::string currentDate(dateBuffer);
                
                // Calculate 30 days ago for data range
                time_t thirtyDaysAgo = now - (30 * 24 * 60 * 60);
                tm thirtyDaysAgoTm_struct;
                tm* thirtyDaysAgoTm;
                #ifdef _WIN32
                    localtime_s(&thirtyDaysAgoTm_struct, &thirtyDaysAgo);
                    thirtyDaysAgoTm = &thirtyDaysAgoTm_struct;
                #else
                    thirtyDaysAgoTm = localtime(&thirtyDaysAgo);
                #endif
                char startDateBuffer[20];
                strftime(startDateBuffer, sizeof(startDateBuffer), "%Y-%m-%d", thirtyDaysAgoTm);
                std::string startDate(startDateBuffer);
                
                Utils::clearScreen();
                std::cout << "\n";
                UI::printCentered("BUSINESS ANALYTICS DASHBOARD (AI)");
                UI::printLine('=', 40);
                UI::printInfo("Data Period: Last 30 Days");
                UI::printInfo("Date Range: " + startDate + " to " + currentDate);
                UI::printInfo("Generated: " + currentDate);
                UI::printLine('=', 60);
                std::cout << std::endl;
                
                aiAnalytics.displayAnalyticsDashboard();
                Utils::pause();
                break;
            }
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error in reporting: " << e.what() << std::endl;
        Utils::pause();
    } catch (...) {
        std::cerr << "Unknown error in reporting" << std::endl;
        Utils::pause();
    }
}

void MenuHandlers::handleAIFeatures(User* currentUser, AuthManager* authManager) {
    try {
        Utils::clearScreen();
        UI::printHeader("AI FEATURES", 60);
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Inventory Forecasting & Demand Prediction" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Sales Analytics & Trends" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back to Main Menu" << UI::COLOR_RESET << std::endl;
        UI::printLine('=', 60);
        
        int choice = getIntInput(std::string(UI::getLeftPadding(30)) + UI::COLOR_BRIGHT_CYAN + "Enter your choice: " + UI::COLOR_RESET, 0, 2);
        
        // Update activity on choice
        if (authManager) {
            authManager->updateLastActivity();
        }
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                Utils::clearScreen();
                // AI Inventory Forecasting
                AIForecasting aiForec(currentUser);
                UI::printSectionTitle("=== Inventory Forecasting ===");
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Forecast Single Product" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Reorder Recommendations" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Critical Stock Alerts" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Predict Stockout Date" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back" << UI::COLOR_RESET << std::endl;
                
                int forecChoice = getIntInput("Choice: ", 0, 4);
                
                // Update activity and check timeout
                if (authManager) {
                    authManager->updateLastActivity();
                    if (authManager->checkSessionTimeout()) {
                        return;
                    }
                }
                
                switch (forecChoice) {
                    case 1: {
                        Utils::clearScreen();
                        UI::printHeader("BROWSE PRODUCTS", 60);
                        InventoryManager invManager(currentUser);
                        auto products = invManager.getAllProducts();
                        invManager.displayProducts(products);
                        std::cout << "\n";
                        UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                        int sequentialNum = getIntInput("Enter ID: ", 0);
                        if (sequentialNum == 0) {
                            UI::printInfo("Operation cancelled.");
                            Utils::pause();
                            break;
                        }
                        
                        int productId = getProductIdFromSequential(products, sequentialNum);
                        if (productId == -1) {
                            UI::printError("Invalid selection. Please enter a valid ID from the list.");
                            Utils::pause();
                            break;
                        }
                        auto forecast = aiForec.forecastDemand(productId, 30);
                        std::vector<ForecastResult> forecasts = {forecast};
                        aiForec.displayForecast(forecasts);
                        Utils::pause();
                        break;
                    }
                    case 2: {
                        Utils::clearScreen();
                        UI::printSectionTitle("=== Reorder Recommendations ===");
                        UI::printInfo("Analyzing all products and generating reorder suggestions...");
                        auto forecasts = aiForec.getReorderRecommendations();
                        aiForec.displayForecast(forecasts);
                        Utils::pause();
                        break;
                    }
                    case 3: {
                        Utils::clearScreen();
                        UI::printSectionTitle("=== Critical Stock Alerts ===");
                        UI::printInfo("Products requiring immediate attention...");
                        auto alerts = aiForec.getCriticalStockAlerts();
                        aiForec.displayForecast(alerts);
                        Utils::pause();
                        break;
                    }
                    case 4: {
                        Utils::clearScreen();
                        UI::printHeader("BROWSE PRODUCTS", 60);
                        InventoryManager invManager(currentUser);
                        auto products = invManager.getAllProducts();
                        invManager.displayProducts(products);
                        std::cout << "\n";
                        UI::printInfo("Enter ID number from the list above (or 0 to cancel)");
                        int sequentialNum = getIntInput("Enter ID: ", 0);
                        if (sequentialNum == 0) {
                            UI::printInfo("Operation cancelled.");
                            Utils::pause();
                            break;
                        }
                        
                        int productId = getProductIdFromSequential(products, sequentialNum);
                        if (productId == -1) {
                            UI::printError("Invalid selection. Please enter a valid ID from the list.");
                            Utils::pause();
                            break;
                        }
                        std::string prediction = aiForec.predictStockoutDate(productId);
                        std::cout << "\n";
                        UI::printCentered("Stockout Prediction: " + prediction);
                        UI::printInfo("Formula: Days Until Stockout = Current Stock / Average Daily Demand");
                        UI::printInfo("Data Source: Last 90 days sales history, Average Daily Demand = (MA7 + EMA) / 2");
                        Utils::pause();
                        break;
                    }
                }
                break;
            }
            
            case 2: {
                Utils::clearScreen();
                // AI Sales Analytics
                AIAnalytics aiAnalytics(currentUser);
                UI::printSectionTitle("=== Sales Analytics ===");
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Sales Trend Analysis" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Predict Next Period Sales" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Customer Segment Analysis" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Top Products" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. Underperforming Products" << UI::COLOR_RESET << std::endl;
                std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back" << UI::COLOR_RESET << std::endl;
                
                int analyticsChoice = getIntInput("Choice: ", 0, 5);
                
                // Update activity and check timeout
                if (authManager) {
                    authManager->updateLastActivity();
                    if (authManager->checkSessionTimeout()) {
                        return;
                    }
                }
                
                switch (analyticsChoice) {
                    case 1: {
                        Utils::clearScreen();
                        UI::printSectionTitle("=== Sales Trend Analysis ===");
                        UI::printInfo("Enter date range for analysis (format: YYYY-MM-DD)");
                        UI::printTip("Example: 2025-09-01 for September 1, 2025");
                        std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                        if (!Utils::isValidDate(startDate)) {
                            UI::printError("Invalid start date format. Please use YYYY-MM-DD");
                            UI::printTip("Example: 2025-09-01 for September 1, 2025");
                            Utils::pause();
                            break;
                        }
                        std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                        if (!Utils::isValidDate(endDate)) {
                            UI::printError("Invalid end date format. Please use YYYY-MM-DD");
                            UI::printTip("Example: 2025-09-30 for September 30, 2025");
                            Utils::pause();
                            break;
                        }
                        auto trend = aiAnalytics.analyzeSalesTrend(startDate, endDate, "Daily");
                        aiAnalytics.displayTrendAnalysis(trend);
                        Utils::pause();
                        break;
                    }
                    case 2: {
                        Utils::clearScreen();
                        UI::printSectionTitle("=== Predict Next Period Sales ===");
                        UI::printInfo("Enter number of days to analyze (7-90 days)");
                        UI::printTip("More days = more data = better accuracy, but slower");
                        int daysBack = getIntInput("Days back for analysis (7-90): ", 7, 90);
                        double prediction = aiAnalytics.predictNextPeriodSales(daysBack);
                        std::cout << "\n";
                        UI::printCentered("Predicted Next Period Sales: " + Utils::formatCurrency(prediction));
                        Utils::pause();
                        break;
                    }
                    case 3: {
                        Utils::clearScreen();
                        UI::printSectionTitle("=== Customer Segment Analysis ===");
                        UI::printInfo("Analyzing customer segments and purchase patterns...");
                        auto segments = aiAnalytics.analyzeCustomerSegments();
                        aiAnalytics.displaySegmentAnalysis(segments);
                        Utils::pause();
                        break;
                    }
                    case 4: {
                        // Top Products Submenu
                        Utils::clearScreen();
                        UI::printSectionTitle("=== TOP PRODUCTS ANALYSIS ===");
                        std::cout << "Select Ranking Criteria:" << std::endl;
                        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Top 5 by Revenue (Highest earning products)" << UI::COLOR_RESET << std::endl;
                        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Top 5 by Units Sold (Most popular products)" << UI::COLOR_RESET << std::endl;
                        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. Top 5 by Profit Margin (Most profitable products)" << UI::COLOR_RESET << std::endl;
                        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Custom Top N by Revenue" << UI::COLOR_RESET << std::endl;
                        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Back" << UI::COLOR_RESET << std::endl;
                        
                        int topChoice = getIntInput("Choice: ", 0, 4);
                        
                        // Update activity and check timeout
                        if (authManager) {
                            authManager->updateLastActivity();
                            if (authManager->checkSessionTimeout()) {
                                return;
                            }
                        }
                        
                        switch (topChoice) {
                            case 1: {
                                // Top 5 by Revenue
                                auto products = aiAnalytics.getTopProducts(5);
                                
                                UI::printSectionTitle("=== TOP 5 PRODUCTS (RANKED BY REVENUE) ===");
                                std::cout << "[*] These products generated the highest total revenue\n" << std::endl;
                                
                                std::cout << std::left << std::setw(5) << "Rank" 
                                          << std::setw(35) << "Product Name"
                                          << std::setw(15) << "Revenue"
                                          << std::setw(12) << "Units Sold"
                                          << std::setw(15) << "Rating" << std::endl;
                                std::cout << UI::COLOR_CYAN << std::string(82, '-') << UI::COLOR_RESET << std::endl;
                                
                                for (int i = 0; i < static_cast<int>(products.size()); i++) {
                                    std::cout << std::left << std::setw(5) << (i+1) 
                                              << std::setw(35) << products[i].productName 
                                              << std::setw(15) << Utils::formatCurrency(products[i].revenue)
                                              << std::setw(12) << products[i].unitsSold
                                              << std::setw(15) << products[i].performanceRating << std::endl;
                                }
                                Utils::pause();
                                break;
                            }
                            case 2: {
                                // Top 5 by Units Sold
                                auto products = aiAnalytics.getTopProductsByUnitsSold(5);
                                
                                UI::printSectionTitle("=== TOP 5 PRODUCTS (RANKED BY UNITS SOLD) ===");
                                std::cout << "[*] These are the best-selling products by quantity\n" << std::endl;
                                
                                std::cout << std::left << std::setw(5) << "Rank" 
                                          << std::setw(35) << "Product Name"
                                          << std::setw(12) << "Units Sold"
                                          << std::setw(15) << "Revenue"
                                          << std::setw(15) << "Rating" << std::endl;
                                std::cout << UI::COLOR_CYAN << std::string(82, '-') << UI::COLOR_RESET << std::endl;
                                
                                for (int i = 0; i < static_cast<int>(products.size()); i++) {
                                    std::cout << std::left << std::setw(5) << (i+1) 
                                              << std::setw(35) << products[i].productName 
                                              << std::setw(12) << products[i].unitsSold
                                              << std::setw(15) << Utils::formatCurrency(products[i].revenue)
                                              << std::setw(15) << products[i].performanceRating << std::endl;
                                }
                                Utils::pause();
                                break;
                            }
                            case 3: {
                                // Top 5 by Profit Margin
                                auto products = aiAnalytics.getTopProductsByProfit(5);
                                
                                UI::printSectionTitle("=== TOP 5 PRODUCTS (RANKED BY PROFIT MARGIN) ===");
                                std::cout << "[*] These products have the highest profit margins\n" << std::endl;
                                
                                std::cout << std::left << std::setw(5) << "Rank" 
                                          << std::setw(35) << "Product Name"
                                          << std::setw(15) << "Profit Margin"
                                          << std::setw(15) << "Revenue"
                                          << std::setw(15) << "Rating" << std::endl;
                                std::cout << UI::COLOR_CYAN << std::string(82, '-') << UI::COLOR_RESET << std::endl;
                                
                                for (int i = 0; i < static_cast<int>(products.size()); i++) {
                                    std::cout << std::left << std::setw(5) << (i+1) 
                                              << std::setw(35) << products[i].productName 
                                              << std::setw(15) << (std::to_string((int)products[i].profitMargin) + "%")
                                              << std::setw(15) << Utils::formatCurrency(products[i].revenue)
                                              << std::setw(15) << products[i].performanceRating << std::endl;
                                }
                                Utils::pause();
                                break;
                            }
                            case 4: {
                                // Custom Top N by Revenue
                                int topN = getIntInput("How many products (1-20): ", 1, 20);
                                auto products = aiAnalytics.getTopProducts(topN);
                                
                                std::string title = "=== Top " + std::to_string(topN) + " Products (RANKED BY REVENUE) ===";
                                UI::printSectionTitle(title);
                                std::cout << "[*] Products are ranked by total revenue generated\n" << std::endl;
                                
                                std::cout << std::left << std::setw(5) << "Rank" 
                                          << std::setw(35) << "Product Name"
                                          << std::setw(15) << "Revenue"
                                          << std::setw(12) << "Units Sold"
                                          << std::setw(15) << "Rating" << std::endl;
                                std::cout << UI::COLOR_CYAN << std::string(82, '-') << UI::COLOR_RESET << std::endl;
                                
                                for (int i = 0; i < static_cast<int>(products.size()); i++) {
                                    std::cout << std::left << std::setw(5) << (i+1) 
                                              << std::setw(35) << products[i].productName 
                                              << std::setw(15) << Utils::formatCurrency(products[i].revenue)
                                              << std::setw(12) << products[i].unitsSold
                                              << std::setw(15) << products[i].performanceRating << std::endl;
                                }
                                Utils::pause();
                                break;
                            }
                        }
                        break;
                    }
                    case 5: {
                        Utils::clearScreen();
                        UI::printSectionTitle("=== Underperforming Products Analysis ===");
                        UI::printInfo("Identifying products with low sales performance...");
                        auto products = aiAnalytics.getUnderperformingProducts(10);
                        
                        UI::printSectionTitle("=== Underperforming Products (RANKED BY LOWEST REVENUE) ===");
                        std::cout << "[*] Products with low sales volume or revenue\n" << std::endl;
                        
                        for (int i = 0; i < static_cast<int>(products.size()); i++) {
                            std::cout << (i+1) << ". " << products[i].productName 
                                      << " - Revenue: " << Utils::formatCurrency(products[i].revenue)
                                      << " - " << products[i].unitsSold << " units sold"
                                      << " ($" << std::fixed << std::setprecision(2) 
                                      << products[i].revenue << ")" << std::endl;
                        }
                        Utils::pause();
                        break;
                    }
                }
                break;
            }
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error in AI features: " << e.what() << std::endl;
        Utils::pause();
    } catch (...) {
        std::cerr << "Unknown error in AI features" << std::endl;
        Utils::pause();
    }
}

std::string MenuHandlers::getInput(const std::string& prompt) {
    std::string input;
    try {
        // Check if prompt already has escape codes (pre-formatted)
        if (prompt.find("\033[") == std::string::npos) {
            // Add left padding and color for non-formatted prompts
            std::cout << std::string(UI::getLeftPadding(30)) << UI::COLOR_BRIGHT_YELLOW << prompt << UI::COLOR_RESET;
        } else {
            // Use prompt as-is if already formatted
            std::cout << prompt;
        }
        // Clear any remaining input
        if (std::cin.peek() == '\n') {
            std::cin.ignore();
        }
        std::getline(std::cin, input);
        return Utils::trim(input);
    } catch (...) {
        std::cin.clear();
        return "";
    }
}

int MenuHandlers::getIntInput(const std::string& prompt, int min, int max) {
    std::string input;
    int result;
    
    while (true) {
        try {
            // Check if prompt already has escape codes (pre-formatted)
            if (prompt.find("\033[") == std::string::npos) {
                // Add left padding and color for non-formatted prompts
                std::cout << std::string(UI::getLeftPadding(30)) << UI::COLOR_BRIGHT_YELLOW << prompt << UI::COLOR_RESET;
            } else {
                // Use prompt as-is if already formatted
                std::cout << prompt;
            }
            
            // Clear input buffer first
            if (std::cin.peek() == '\n') {
                std::cin.ignore();
            }
            
            std::getline(std::cin, input);
            input = Utils::trim(input);
            
            if (input.empty()) {
                UI::printWarning("Input cannot be empty. Please try again.");
                continue;
            }
            
            if (Utils::safeStringToInt(input, result)) {
                // No validation if both are -1 (accept any integer)
                if (min == -1 && max == -1) {
                    return result;
                }
                
                // Only min specified (max = -1 means no upper limit)
                if (min != -1 && max == -1) {
                    if (result >= min) {
                        return result;
                    }
                    UI::printWarning("Please enter a number >= " + std::to_string(min));
                    UI::printTip("Example: " + std::to_string(min) + " or higher");
                    continue;
                }
                
                // Both min and max specified
                if (min != -1 && max != -1) {
                    if (result >= min && result <= max) {
                        return result;
                    }
                    UI::printWarning("Please enter a number between " + std::to_string(min) + " and " + std::to_string(max));
                    UI::printTip("Example: " + std::to_string(min) + " or " + std::to_string(max));
                    continue;
                }
                
                // Only max specified (min = -1)
                if (min == -1 && max != -1) {
                    if (result <= max) {
                        return result;
                    }
                    UI::printWarning("Please enter a number <= " + std::to_string(max));
                    UI::printTip("Example: " + std::to_string(max) + " or lower");
                    continue;
                }
            } else {
                UI::printWarning("Invalid input! Please enter NUMBERS ONLY.");
                if (min != -1) {
                    UI::printTip("Example: " + std::to_string(min));
                } else {
                    UI::printTip("Example: 123");
                }
            }
        } catch (...) {
            UI::printError("Unexpected error. Please try again.");
            std::cin.clear();
            std::cin.ignore((std::numeric_limits<std::streamsize>::max)(), '\n');
        }
    }
}

double MenuHandlers::getDoubleInput(const std::string& prompt, double min, double max) {
    std::string input;
    double result;
    
    while (true) {
        try {
            // Check if prompt already has escape codes (pre-formatted)
            if (prompt.find("\033[") == std::string::npos) {
                // Add left padding and color for non-formatted prompts
                std::cout << std::string(UI::getLeftPadding(30)) << UI::COLOR_BRIGHT_YELLOW << prompt << UI::COLOR_RESET;
            } else {
                // Use prompt as-is if already formatted
                std::cout << prompt;
            }
            
            // Clear input buffer first
            if (std::cin.peek() == '\n') {
                std::cin.ignore();
            }
            
            std::getline(std::cin, input);
            input = Utils::trim(input);
            
            if (input.empty()) {
                UI::printWarning("Input cannot be empty. Please try again.");
                continue;
            }
            
            if (Utils::safeStringToDouble(input, result)) {
                if (result >= min && result <= max) {
                    return result;
                }
                std::ostringstream oss;
                oss << std::fixed << std::setprecision(2) << "Amount must be between $" << min << " and $" << max;
                UI::printWarning(oss.str());
                UI::printTip("Example: 100.50 or 1500.75");
            } else {
                UI::printWarning("Invalid input! Please enter a DECIMAL NUMBER.");
                UI::printTip("Examples: 10.50, 100.00, 2500.99");
            }
        } catch (...) {
            UI::printError("Unexpected error. Please try again.");
            std::cin.clear();
            std::cin.ignore((std::numeric_limits<std::streamsize>::max)(), '\n');
        }
    }
}

std::string MenuHandlers::selectSupplier() {
    try {
        Utils::clearScreen();
        UI::printHeader("SELECT SUPPLIER", 60);
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_WHITE << "Common DIOR Suppliers:" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "1. Dior Paris (Main Headquarters)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "2. Dior Beauty / Christian Dior Parfums" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "3. LVMH Fashion Group" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "4. Dior Singapore (Asia Pacific)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "5. Dior Hong Kong (Greater China)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "6. Dior New York (Americas)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "7. Dior London (Europe)" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "8. [Custom] Enter your own supplier name" << UI::COLOR_RESET << std::endl;
        std::cout << UI::getLeftPadding(50) << UI::COLOR_BRIGHT_GREEN << "0. Cancel" << UI::COLOR_RESET << std::endl;
        UI::printLine('=', 60);
        
        int choice = getIntInput("Select supplier (0-8): ", 0, 8);
        
        switch (choice) {
            case 0:
                return "0";  // Cancel indicator
            case 1:
                return "Dior Paris";
            case 2:
                return "Dior Beauty";
            case 3:
                return "LVMH Fashion Group";
            case 4:
                return "Dior Singapore";
            case 5:
                return "Dior Hong Kong";
            case 6:
                return "Dior New York";
            case 7:
                return "Dior London";
            case 8: {
                UI::printInfo("Enter custom supplier name (or 0 to cancel)");
                std::string customSupplier = getInput("Supplier Name: ");
                if (customSupplier.empty() || customSupplier == "0") {
                    UI::printWarning("Operation cancelled.");
                    return "0";
                }
                UI::printSuccess("Custom supplier: " + customSupplier);
                return customSupplier;
            }
            default:
                return "Dior Paris";  // Default fallback
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error selecting supplier: " << e.what() << std::endl;
        return "Dior Paris";  // Safe default
    } catch (...) {
        std::cerr << "Unknown error selecting supplier" << std::endl;
        return "Dior Paris";  // Safe default
    }
}

void MenuHandlers::handleChangePassword(UserManager& userManager, User* currentUser) {
    try {
        if (!currentUser) {
            UI::printError("No user logged in");
            Utils::pause();
            return;
        }
        
        Utils::clearScreen();
        UI::printHeader("CHANGE MY PASSWORD", 60);
        std::cout << "\n";
        
        UI::printSectionHeader("PASSWORD REQUIREMENTS", UI::ICON_INFO);
        UI::printInfo("  - Minimum 8 characters");
        UI::printInfo("  - At least 1 uppercase letter (A-Z)");
        UI::printInfo("  - At least 1 lowercase letter (a-z)");
        UI::printInfo("  - At least 1 number (0-9)");
        UI::printInfo("  - At least 1 special character (!@#$%^&*)");
        UI::printTip("Example: MyPass123!");
        std::cout << "\n";
        
        UI::printCentered("Enter your current password for verification", UI::COLOR_BRIGHT_YELLOW);
        std::cout << std::string(UI::getLeftPadding(30)) << "Current Password: ";
        std::string currentPassword = Utils::getPasswordInput();
        
        std::cout << "\n";
        UI::printCentered("Enter your new password (must meet requirements above)", UI::COLOR_BRIGHT_YELLOW);
        std::cout << std::string(UI::getLeftPadding(30)) << "New Password: ";
        std::string newPassword = Utils::getPasswordInput();
        
        std::cout << "\n";
        UI::printCentered("Re-enter your new password to confirm", UI::COLOR_BRIGHT_YELLOW);
        std::cout << std::string(UI::getLeftPadding(30)) << "Confirm Password: ";
        std::string confirmPassword = Utils::getPasswordInput();
        
        if (newPassword != confirmPassword) {
            UI::printError("Passwords don't match!");
            UI::printTip("Make sure you type the exact same password twice.");
        } else if (userManager.changePassword(currentUser->getUserId(), currentPassword, newPassword)) {
            UI::printSuccess("Password changed successfully!");
        } else {
            UI::printError("Failed to change password. Please check your current password.");
        }
        Utils::pause();
        
    } catch (const std::exception& e) {
        UI::printError("Error changing password: " + std::string(e.what()));
        Utils::pause();
    } catch (...) {
        UI::printError("Unknown error changing password");
        Utils::pause();
    }
}

// =========================================================================
// CENTERED MENU HELPER FUNCTIONS
// =========================================================================

void MenuHandlers::printMenuHeader(const std::string& title) {
    std::string leftPad = UI::getLeftPadding(static_cast<int>(title.length()) + 4);
    std::cout << "\n" << leftPad << UI::COLOR_BRIGHT_CYAN << UI::COLOR_BOLD
              << "========== " << title << " ==========" << UI::COLOR_RESET << std::endl;
}

void MenuHandlers::printMenuOptions(const std::vector<std::string>& options) {
    if (options.empty()) return;
    
    // Find the longest option for consistent width
    size_t maxLen = 0;
    for (const auto& opt : options) {
        if (opt.length() > maxLen) maxLen = opt.length();
    }
    
    std::string leftPad = UI::getLeftPadding(static_cast<int>(maxLen) + 2);
    
    for (const auto& option : options) {
        std::cout << leftPad << UI::COLOR_BRIGHT_GREEN << option << UI::COLOR_RESET << std::endl;
    }
    
    // Print separator (consistent 60-character width)
    UI::printLine('=', 60);
}

void MenuHandlers::printSectionTitle(const std::string& title) {
    std::string leftPad = UI::getLeftPadding(static_cast<int>(title.length()));
    std::cout << "\n" << leftPad << UI::COLOR_BRIGHT_YELLOW << UI::COLOR_BOLD
              << "=== " << title << " ===" << UI::COLOR_RESET << std::endl;
}

int MenuHandlers::getUserIdFromSequential(const std::vector<std::unique_ptr<User>>& users, int sequentialNum) {
    if (sequentialNum <= 0 || sequentialNum > static_cast<int>(users.size())) {
        return -1;
    }
    
    int index = 0;
    for (const auto& user : users) {
        if (!user) continue;
        index++;
        if (index == sequentialNum) {
            return user->getUserId();
        }
    }
    
    return -1;
}

int MenuHandlers::getProductIdFromSequential(const std::vector<std::unique_ptr<Product>>& products, int sequentialNum) {
    if (sequentialNum <= 0 || sequentialNum > static_cast<int>(products.size())) {
        return -1;
    }
    
    int index = 0;
    for (const auto& product : products) {
        if (!product) continue;
        index++;
        if (index == sequentialNum) {
            return product->getProductId();
        }
    }
    
    return -1;
}

int MenuHandlers::getCustomerIdFromSequential(const std::vector<Customer>& customers, int sequentialNum) {
    if (sequentialNum <= 0 || sequentialNum > static_cast<int>(customers.size())) {
        return -1;
    }
    
    return customers[sequentialNum - 1].customerId;
}
