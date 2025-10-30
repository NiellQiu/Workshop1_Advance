#include "../include/Database.h"
#include "../include/Config.h"
#include "../include/AuthManager.h"
#include "../include/UserManager.h"
#include "../include/InventoryManager.h"
#include "../include/SalesModule.h"
#include "../include/ReportingModule.h"
#include "../include/CustomerManager.h"
#include "../include/AIRecommendations.h"
#include "../include/AIForecasting.h"
#include "../include/AIAnalytics.h"
#include "../include/Utils.h"
#include <iostream>
#include <string>
#include <limits>
#include <memory>

// Function prototypes
void displayMainMenu();
void displaySuperadminMenu();
void displayAdminMenu();
void displayStoreManagerMenu();
void displaySalesAssociateMenu();
bool handleLogin(AuthManager& authManager);
void handleUserManagement(UserManager& userManager);
void handleInventoryManagement(InventoryManager& invManager);
void handleSalesProcessing(SalesModule& salesModule);
void handleReporting(ReportingModule& reportingModule);
void handleAIFeatures(User* currentUser);
std::string getInput(const std::string& prompt);
int getIntInput(const std::string& prompt, int min = -1, int max = -1);
double getDoubleInput(const std::string& prompt, double min = 0.0, double max = 999999.99);

int main() {
    try {
        std::cout << "========================================" << std::endl;
        std::cout << " DESIGNER RETAIL MANAGEMENT SYSTEM" << std::endl;
        std::cout << "========================================\n" << std::endl;
        
        // Initialize configuration
        Config* config = Config::getInstance();
        if (!config) {
            std::cerr << "Fatal Error: Failed to initialize configuration" << std::endl;
            return 1;
        }
        
        config->loadConfig();
        
        // Initialize database connection
        Database* db = Database::getInstance();
        if (!db) {
            std::cerr << "Fatal Error: Failed to get database instance" << std::endl;
            return 1;
        }
        
        std::cout << "Connecting to database..." << std::endl;
        if (!db->connect(config->DB_HOST, config->DB_USER, config->DB_PASSWORD, 
                        config->DB_NAME, config->DB_PORT)) {
            std::cerr << "\nFatal Error: Database connection failed!" << std::endl;
            std::cerr << "Please ensure XAMPP MySQL is running and database is created." << std::endl;
            std::cerr << "Run the database_schema.sql file in phpMyAdmin first." << std::endl;
            return 1;
        }
        
        // Initialize authentication manager
        AuthManager authManager;
        
        // Main application loop
        bool running = true;
        while (running) {
            try {
                if (!authManager.isLoggedIn()) {
                    displayMainMenu();
                    
                    int choice = getIntInput("Enter your choice: ", 1, 2);
                    
                    if (choice == 1) {
                        if (!handleLogin(authManager)) {
                            continue;
                        }
                    } else if (choice == 2) {
                        std::cout << "\nThank you for using Designer Retail Management System!" << std::endl;
                        running = false;
                        continue;
                    }
                }
                
                if (!authManager.isLoggedIn()) {
                    continue;
                }
                
                // Check session timeout
                if (authManager.checkSessionTimeout()) {
                    continue;
                }
                
                User* currentUser = authManager.getCurrentUser();
                if (!currentUser) {
                    authManager.logout();
                    continue;
                }
                
                // Update activity timestamp
                authManager.updateActivity();
                
                // Display role-specific menu
                UserRole role = currentUser->getRole();
                
                switch (role) {
                    case UserRole::SUPERADMIN:
                        displaySuperadminMenu();
                        break;
                    case UserRole::ADMIN:
                        displayAdminMenu();
                        break;
                    case UserRole::STORE_MANAGER:
                        displayStoreManagerMenu();
                        break;
                    case UserRole::SALES_ASSOCIATE:
                        displaySalesAssociateMenu();
                        break;
                    default:
                        std::cerr << "Error: Unknown user role" << std::endl;
                        authManager.logout();
                        continue;
                }
                
                // Get valid choice range based on role
                int maxChoice;
                if (role == UserRole::SUPERADMIN || role == UserRole::ADMIN) {
                    maxChoice = 8;
                } else if (role == UserRole::STORE_MANAGER) {
                    maxChoice = 7;
                } else { // SALES_ASSOCIATE
                    maxChoice = 5;
                }
                
                int choice = getIntInput("\nEnter your choice: ", 0, maxChoice);
                
                if (choice == 0) {
                    authManager.logout();
                    std::cout << "Logged out successfully!" << std::endl;
                    continue;
                }
                
                // Initialize managers
                UserManager userManager(currentUser);
                CustomerManager customerManager(currentUser);
                InventoryManager invManager(currentUser);
                SalesModule salesModule(currentUser);
                ReportingModule reportingModule(currentUser);
                
                // Handle menu choices based on role
                switch (choice) {
                    case 1: // User Management or Customer Management for Store Manager
                        if (role == UserRole::SALES_ASSOCIATE) {
                            handleSalesProcessing(salesModule);
                        } else if (role == UserRole::STORE_MANAGER) {
                            handleCustomerManagement(customerManager);
                        } else {
                            handleUserManagement(userManager);
                        }
                        break;
                        
                    case 2: // Customer Management (Admin/Superadmin) or Inventory (Store Manager) or Products (Sales)
                        if (role == UserRole::SALES_ASSOCIATE) {
                            // View products only
                            auto products = invManager.getAllProducts();
                            invManager.displayProducts(products);
                            Utils::pause();
                        } else if (role == UserRole::STORE_MANAGER) {
                            handleInventoryManagement(invManager);
                        } else {
                            handleCustomerManagement(customerManager);
                        }
                        break;
                        
                    case 3: // Inventory (Superadmin/Admin) or Sales Processing (Store Manager) or Check Customer (Sales Associate)
                        if (role == UserRole::SALES_ASSOCIATE) {
                            // Quick customer lookup for Sales Associates
                            Utils::clearScreen();
                            std::cout << "\n========== 👥 CHECK CUSTOMER INFO ==========" << std::endl;
                            std::string searchTerm = getInput("Enter customer name, phone, or email: ");
                            auto customers = customerManager.searchCustomers(searchTerm);
                            customerManager.displayCustomers(customers);
                            Utils::pause();
                        } else if (role == UserRole::STORE_MANAGER) {
                            handleSalesProcessing(salesModule); // Store Manager can process sales
                        } else {
                            handleInventoryManagement(invManager);
                        }
                        break;
                        
                    case 4: // Sales (Superadmin/Admin) or Reports (Store Manager) or AI Features (Sales Associate)
                        if (role == UserRole::SALES_ASSOCIATE) {
                            handleAIFeatures(currentUser);
                        } else if (role == UserRole::STORE_MANAGER) {
                            handleReporting(reportingModule);
                        } else {
                            handleSalesProcessing(salesModule);
                        }
                        break;
                        
                    case 5: // Reports (Superadmin/Admin) or Low Stock (Store Manager) or Change Password (Sales Associate)
                        if (role == UserRole::SALES_ASSOCIATE) {
                            // Change password for Sales Associate
                            Utils::clearScreen();
                            std::cout << "\n════════════════════════════════════════" << std::endl;
                            std::cout << "    🔑 CHANGE MY PASSWORD" << std::endl;
                            std::cout << "════════════════════════════════════════\n" << std::endl;
                            
                            std::cout << "📋 PASSWORD REQUIREMENTS:" << std::endl;
                            std::cout << "   • Minimum 8 characters" << std::endl;
                            std::cout << "   • At least 1 uppercase letter (A-Z)" << std::endl;
                            std::cout << "   • At least 1 lowercase letter (a-z)" << std::endl;
                            std::cout << "   • At least 1 number (0-9)" << std::endl;
                            std::cout << "   • At least 1 special character (!@#$%^&*)" << std::endl;
                            std::cout << "   • Example: MyPass123!" << std::endl;
                            std::cout << "════════════════════════════════════════\n" << std::endl;
                            
                            std::cout << "💡 Enter your current password for verification\n";
                            std::cout << "Current Password: ";
                            std::string currentPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Enter your new password (must meet requirements above)\n";
                            std::cout << "New Password: ";
                            std::string newPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Re-enter your new password to confirm\n";
                            std::cout << "Confirm Password: ";
                            std::string confirmPassword = Utils::getPasswordInput();
                            
                            if (newPassword != confirmPassword) {
                                std::cerr << "\n❌ ERROR: Passwords don't match!" << std::endl;
                                std::cout << "💡 TIP: Make sure you type the exact same password twice." << std::endl;
                            } else if (userManager.changePassword(currentUser->getUserId(), currentPassword, newPassword)) {
                                std::cout << "\n✅ Password changed successfully!" << std::endl;
                            } else {
                                std::cerr << "\n❌ Failed to change password. Please check your current password." << std::endl;
                            }
                            Utils::pause();
                        } else if (role == UserRole::STORE_MANAGER) {
                            invManager.displayLowStockAlerts();
                            Utils::pause();
                        } else {
                            handleReporting(reportingModule);
                        }
                        break;
                        
                    case 6: // Low Stock (Superadmin/Admin) or AI Features (Store Manager)
                        if (role == UserRole::STORE_MANAGER) {
                            handleAIFeatures(currentUser);
                        } else if (role != UserRole::SALES_ASSOCIATE) {
                            invManager.displayLowStockAlerts();
                            Utils::pause();
                        }
                        break;
                        
                    case 7: // AI Features (Superadmin/Admin) or Change Password (Manager)
                        if (role == UserRole::SUPERADMIN || role == UserRole::ADMIN) {
                            handleAIFeatures(currentUser);
                        } else if (role == UserRole::STORE_MANAGER) {
                            // Change password for Store Manager
                            Utils::clearScreen();
                            std::cout << "\n════════════════════════════════════════" << std::endl;
                            std::cout << "    🔑 CHANGE MY PASSWORD" << std::endl;
                            std::cout << "════════════════════════════════════════" << std::endl;
                            std::cout << "\n📋 PASSWORD REQUIREMENTS:" << std::endl;
                            std::cout << "   • Minimum 8 characters" << std::endl;
                            std::cout << "   • At least 1 uppercase letter (A-Z)" << std::endl;
                            std::cout << "   • At least 1 lowercase letter (a-z)" << std::endl;
                            std::cout << "   • At least 1 number (0-9)" << std::endl;
                            std::cout << "   • At least 1 special character (!@#$%^&*)" << std::endl;
                            std::cout << "   • Example: MyPass123!" << std::endl;
                            std::cout << "════════════════════════════════════════\n" << std::endl;
                            
                            std::cout << "💡 Enter your current password for verification\n";
                            std::cout << "Current Password: ";
                            std::string oldPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Enter your new password (must meet requirements above)\n";
                            std::cout << "New Password: ";
                            std::string newPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Re-enter your new password to confirm\n";
                            std::cout << "Confirm Password: ";
                            std::string confirmPassword = Utils::getPasswordInput();
                            
                            if (newPassword != confirmPassword) {
                                std::cerr << "\n❌ ERROR: Passwords don't match!" << std::endl;
                                std::cerr << "💡 TIP: Make sure you type the exact same password twice." << std::endl;
                            } else {
                                userManager.changePassword(currentUser->getUserId(), oldPassword, newPassword);
                            }
                            Utils::pause();
                        }
                        break;
                        
                    case 8: // Change My Password (Superadmin/Admin)
                        if (role == UserRole::SUPERADMIN || role == UserRole::ADMIN) {
                            Utils::clearScreen();
                            std::cout << "\n════════════════════════════════════════" << std::endl;
                            std::cout << "    🔑 CHANGE MY PASSWORD" << std::endl;
                            std::cout << "════════════════════════════════════════" << std::endl;
                            std::cout << "\n📋 PASSWORD REQUIREMENTS:" << std::endl;
                            std::cout << "   • Minimum 8 characters" << std::endl;
                            std::cout << "   • At least 1 uppercase letter (A-Z)" << std::endl;
                            std::cout << "   • At least 1 lowercase letter (a-z)" << std::endl;
                            std::cout << "   • At least 1 number (0-9)" << std::endl;
                            std::cout << "   • At least 1 special character (!@#$%^&*)" << std::endl;
                            std::cout << "   • Example: MyPass123!" << std::endl;
                            std::cout << "════════════════════════════════════════\n" << std::endl;
                            
                            std::cout << "💡 Enter your current password for verification\n";
                            std::cout << "Current Password: ";
                            std::string oldPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Enter your new password (must meet requirements above)\n";
                            std::cout << "New Password: ";
                            std::string newPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Re-enter your new password to confirm\n";
                            std::cout << "Confirm Password: ";
                            std::string confirmPassword = Utils::getPasswordInput();
                            
                            if (newPassword != confirmPassword) {
                                std::cerr << "\n❌ ERROR: Passwords don't match!" << std::endl;
                                std::cerr << "💡 TIP: Make sure you type the exact same password twice." << std::endl;
                            } else {
                                userManager.changePassword(currentUser->getUserId(), oldPassword, newPassword);
                            }
                            Utils::pause();
                        }
                        break;
                        
                    case 4: // Change My Password (Sales Associate)
                        if (role == UserRole::SALES_ASSOCIATE) {
                            Utils::clearScreen();
                            std::cout << "\n════════════════════════════════════════" << std::endl;
                            std::cout << "    🔑 CHANGE MY PASSWORD" << std::endl;
                            std::cout << "════════════════════════════════════════" << std::endl;
                            std::cout << "\n📋 PASSWORD REQUIREMENTS:" << std::endl;
                            std::cout << "   • Minimum 8 characters" << std::endl;
                            std::cout << "   • At least 1 uppercase letter (A-Z)" << std::endl;
                            std::cout << "   • At least 1 lowercase letter (a-z)" << std::endl;
                            std::cout << "   • At least 1 number (0-9)" << std::endl;
                            std::cout << "   • At least 1 special character (!@#$%^&*)" << std::endl;
                            std::cout << "   • Example: MyPass123!" << std::endl;
                            std::cout << "════════════════════════════════════════\n" << std::endl;
                            
                            std::cout << "💡 Enter your current password for verification\n";
                            std::cout << "Current Password: ";
                            std::string oldPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Enter your new password (must meet requirements above)\n";
                            std::cout << "New Password: ";
                            std::string newPassword = Utils::getPasswordInput();
                            
                            std::cout << "\n💡 Re-enter your new password to confirm\n";
                            std::cout << "Confirm Password: ";
                            std::string confirmPassword = Utils::getPasswordInput();
                            
                            if (newPassword != confirmPassword) {
                                std::cerr << "\n❌ ERROR: Passwords don't match!" << std::endl;
                                std::cerr << "💡 TIP: Make sure you type the exact same password twice." << std::endl;
                            } else {
                                userManager.changePassword(currentUser->getUserId(), oldPassword, newPassword);
                            }
                            Utils::pause();
                        }
                        break;
                        
                    default:
                        std::cout << "Invalid choice. Please try again." << std::endl;
                        Utils::pause();
                        break;
                }
                
            } catch (const std::bad_alloc& e) {
                std::cerr << "\nMemory allocation error: " << e.what() << std::endl;
                std::cerr << "System may be low on memory. Please restart the application." << std::endl;
                Utils::pause();
            } catch (const std::exception& e) {
                std::cerr << "\nError: " << e.what() << std::endl;
                Utils::pause();
            } catch (...) {
                std::cerr << "\nUnknown error occurred" << std::endl;
                Utils::pause();
            }
        }
        
        return 0;
        
    } catch (const std::bad_alloc& e) {
        std::cerr << "Fatal memory allocation error: " << e.what() << std::endl;
        return 1;
    } catch (const std::exception& e) {
        std::cerr << "Fatal error: " << e.what() << std::endl;
        return 1;
    } catch (...) {
        std::cerr << "Fatal unknown error occurred" << std::endl;
        return 1;
    }
}

void displayMainMenu() {
    Utils::clearScreen();
    UI::printHeader("DESIGNER RETAIL MANAGEMENT SYSTEM", UI::MENU_WIDTH);
    
    std::vector<std::string> options = {
        "1. " + UI::ICON_KEY + " Login",
        "2. " + UI::ICON_USER + " Exit"
    };
    
    UI::printMenuBox("", options);
}

void displaySuperadminMenu() {
    Utils::clearScreen();
    UI::printHeader("SUPERADMIN DASHBOARD", UI::MENU_WIDTH);
    
    std::vector<std::string> options = {
        "1. " + UI::ICON_USERS + " User Management",
        "2. " + UI::ICON_USERS + " Customer Management",
        "3. " + UI::ICON_BOX + " Inventory Management",
        "4. " + UI::ICON_CART + " Sales Processing",
        "5. " + UI::ICON_CHART + " Reports",
        "6. " + UI::ICON_WARNING + " Low Stock Alerts",
        "7. " + UI::ICON_ROBOT + " AI Features",
        "8. " + UI::ICON_KEY + " Change My Password",
        "0. " + UI::ICON_USER + " Logout"
    };
    
    UI::printMenuBox("", options);
}

void displayAdminMenu() {
    Utils::clearScreen();
    UI::printHeader("ADMIN DASHBOARD", UI::MENU_WIDTH);
    
    std::vector<std::string> options = {
        "1. " + UI::ICON_USERS + " User Management",
        "2. " + UI::ICON_USERS + " Customer Management",
        "3. " + UI::ICON_BOX + " Inventory Management",
        "4. " + UI::ICON_CART + " Sales Processing",
        "5. " + UI::ICON_CHART + " Reports",
        "6. " + UI::ICON_WARNING + " Low Stock Alerts",
        "7. " + UI::ICON_ROBOT + " AI Features",
        "8. " + UI::ICON_KEY + " Change My Password",
        "0. " + UI::ICON_USER + " Logout"
    };
    
    UI::printMenuBox("", options);
}

void displayStoreManagerMenu() {
    Utils::clearScreen();
    UI::printHeader("STORE MANAGER DASHBOARD", UI::MENU_WIDTH);
    
    std::vector<std::string> options = {
        "1. " + UI::ICON_USERS + " Customer Management",
        "2. " + UI::ICON_BOX + " Inventory Management",
        "3. " + UI::ICON_CART + " Sales Processing",
        "4. " + UI::ICON_CHART + " Reports",
        "5. " + UI::ICON_WARNING + " Low Stock Alerts",
        "6. " + UI::ICON_ROBOT + " AI Features",
        "7. " + UI::ICON_KEY + " Change My Password",
        "0. " + UI::ICON_USER + " Logout"
    };
    
    UI::printMenuBox("", options);
}

void displaySalesAssociateMenu() {
    Utils::clearScreen();
    UI::printHeader("SALES ASSOCIATE DASHBOARD", UI::MENU_WIDTH);
    
    std::vector<std::string> options = {
        "1. " + UI::ICON_CART + " Sales Processing",
        "2. " + UI::ICON_SEARCH + " View Products",
        "3. " + UI::ICON_USERS + " Check Customer Points & Segment",
        "4. " + UI::ICON_ROBOT + " AI Product Recommendations",
        "5. " + UI::ICON_KEY + " Change My Password",
        "0. " + UI::ICON_USER + " Logout"
    };
    
    UI::printMenuBox("", options);
}

bool handleLogin(AuthManager& authManager) {
    try {
        std::string username = getInput("\nUsername: ");
        std::cout << "Password: ";
        std::string password = Utils::getPasswordInput();
        
        if (authManager.login(username, password)) {
            Utils::pause();
            return true;
        }
        
        Utils::pause();
        return false;
        
    } catch (const std::exception& e) {
        std::cerr << "Login error: " << e.what() << std::endl;
        Utils::pause();
        return false;
    } catch (...) {
        std::cerr << "Unknown login error" << std::endl;
        Utils::pause();
        return false;
    }
}

void handleUserManagement(UserManager& userManager) {
    try {
        Utils::clearScreen();
        std::cout << "\n========== USER MANAGEMENT ==========" << std::endl;
        std::cout << "1. View All Users" << std::endl;
        std::cout << "2. Create New User" << std::endl;
        std::cout << "3. Update User" << std::endl;
        std::cout << "4. Delete User" << std::endl;
        std::cout << "5. Reset User Password" << std::endl;
        std::cout << "6. 🔓 Activate/Deactivate User Account" << std::endl;
        std::cout << "7. 🔑 Unlock User Account (Clear Failed Logins)" << std::endl;
        std::cout << "0. Back to Main Menu" << std::endl;
        std::cout << "=====================================" << std::endl;
        
        int choice = getIntInput("Enter your choice: ", 0, 7);
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                auto users = userManager.getAllUsers();
                userManager.displayUsers(users);
                Utils::pause();
                break;
            }
            
            case 2: {
                std::string username = getInput("Username: ");
                std::cout << "Password: ";
                std::string password = Utils::getPasswordInput();
                std::string email = getInput("Email: ");
                std::string fullName = getInput("Full Name: ");
                
                std::cout << "\nSelect Role:" << std::endl;
                std::cout << "1. Superadmin" << std::endl;
                std::cout << "2. Admin" << std::endl;
                std::cout << "3. Sales Associate" << std::endl;
                std::cout << "4. Store Manager" << std::endl;
                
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
                int userId = getIntInput("Enter User ID to update: ", 1);
                std::string email = getInput("New Email: ");
                std::string fullName = getInput("New Full Name: ");
                
                std::cout << "\nSelect New Role:" << std::endl;
                std::cout << "1. Superadmin" << std::endl;
                std::cout << "2. Admin" << std::endl;
                std::cout << "3. Sales Associate" << std::endl;
                std::cout << "4. Store Manager" << std::endl;
                
                int roleChoice = getIntInput("Role: ", 1, 4);
                UserRole role;
                
                switch (roleChoice) {
                    case 1: role = UserRole::SUPERADMIN; break;
                    case 2: role = UserRole::ADMIN; break;
                    case 3: role = UserRole::SALES_ASSOCIATE; break;
                    case 4: role = UserRole::STORE_MANAGER; break;
                    default: role = UserRole::SALES_ASSOCIATE; break;
                }
                
                userManager.updateUser(userId, email, fullName, role);
                Utils::pause();
                break;
            }
            
            case 4: {
                int userId = getIntInput("Enter User ID to delete: ", 1);
                std::string confirm = getInput("Are you sure? (yes/no): ");
                
                if (Utils::toLowerCase(confirm) == "yes") {
                    userManager.deleteUser(userId);
                }
                Utils::pause();
                break;
            }
            
            case 5: {
                int userId = getIntInput("Enter User ID: ", 1);
                std::cout << "New Password: ";
                std::string newPassword = Utils::getPasswordInput();
                
                userManager.resetPassword(userId, newPassword);
                Utils::pause();
                break;
            }
            
            case 6: {
                int userId = getIntInput("Enter User ID: ", 1);
                std::cout << "\nSelect Action:" << std::endl;
                std::cout << "1. ✅ Activate Account" << std::endl;
                std::cout << "2. 🚫 Deactivate Account" << std::endl;
                
                int action = getIntInput("Action: ", 1, 2);
                bool activate = (action == 1);
                
                std::string confirm = getInput("Are you sure? (yes/no): ");
                if (Utils::toLowerCase(confirm) == "yes") {
                    userManager.toggleUserStatus(userId, activate);
                }
                Utils::pause();
                break;
            }
            
            case 7: {
                std::string username = getInput("Enter Username to unlock: ");
                std::string confirm = getInput("Clear all failed login attempts? (yes/no): ");
                
                if (Utils::toLowerCase(confirm) == "yes") {
                    Database* db = Database::getInstance();
                    try {
                        std::string query = "DELETE FROM login_attempts WHERE username = ? AND success = FALSE";
                        auto pstmt = db->prepareStatement(query);
                        pstmt->setString(1, username);
                        int deleted = pstmt->executeUpdate();
                        
                        std::cout << "✅ Account unlocked! Cleared " << deleted << " failed login attempts." << std::endl;
                        std::cout << "✅ User '" << username << "' can now login again." << std::endl;
                    } catch (sql::SQLException& e) {
                        std::cerr << "❌ Error unlocking account: " << e.what() << std::endl;
                    }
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

void handleInventoryManagement(InventoryManager& invManager) {
    try {
        Utils::clearScreen();
        std::cout << "\n========== INVENTORY MANAGEMENT ==========" << std::endl;
        std::cout << "1. View All Products" << std::endl;
        std::cout << "2. Add New Product" << std::endl;
        std::cout << "3. Update Product" << std::endl;
        std::cout << "4. Search Products" << std::endl;
        std::cout << "5. Restock Product" << std::endl;
        std::cout << "6. Adjust Stock" << std::endl;
        std::cout << "7. View Low Stock Products" << std::endl;
        std::cout << "8. Scan Barcode" << std::endl;
        std::cout << "0. Back to Main Menu" << std::endl;
        std::cout << "===========================================" << std::endl;
        
        int choice = getIntInput("Enter your choice: ", 0, 8);
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                auto products = invManager.getAllProducts();
                invManager.displayProducts(products);
                Utils::pause();
                break;
            }
            
            case 2: {
                std::string barcode = getInput("Barcode: ");
                std::string name = getInput("Product Name: ");
                std::string description = getInput("Description: ");
                int categoryId = getIntInput("Category ID: ", 1);
                double price = getDoubleInput("Price: ");
                double cost = getDoubleInput("Cost: ");
                int stock = getIntInput("Initial Stock: ", 0);
                int reorderLevel = getIntInput("Reorder Level: ", 0);
                std::string supplier = getInput("Supplier: ");
                
                invManager.addProduct(barcode, name, description, categoryId,
                                     price, cost, stock, reorderLevel, supplier);
                Utils::pause();
                break;
            }
            
            case 3: {
                int productId = getIntInput("Enter Product ID to update: ", 1);
                std::string name = getInput("Product Name: ");
                std::string description = getInput("Description: ");
                int categoryId = getIntInput("Category ID: ", 1);
                double price = getDoubleInput("Price: ");
                double cost = getDoubleInput("Cost: ");
                int reorderLevel = getIntInput("Reorder Level: ", 0);
                std::string supplier = getInput("Supplier: ");
                
                invManager.updateProduct(productId, name, description, categoryId,
                                        price, cost, reorderLevel, supplier);
                Utils::pause();
                break;
            }
            
            case 4: {
                std::string searchTerm = getInput("Search (name or barcode): ");
                auto products = invManager.searchProducts(searchTerm);
                invManager.displayProducts(products);
                Utils::pause();
                break;
            }
            
            case 5: {
                int productId = getIntInput("Enter Product ID: ", 1);
                int quantity = getIntInput("Quantity to add: ", 1);
                std::string notes = getInput("Notes: ");
                
                invManager.restockProduct(productId, quantity, notes);
                Utils::pause();
                break;
            }
            
            case 6: {
                int productId = getIntInput("Enter Product ID: ", 1);
                int newQuantity = getIntInput("New Stock Quantity: ", 0);
                std::string notes = getInput("Notes: ");
                
                invManager.adjustStock(productId, newQuantity, notes);
                Utils::pause();
                break;
            }
            
            case 7: {
                auto products = invManager.getLowStockProducts();
                invManager.displayProducts(products);
                Utils::pause();
                break;
            }
            
            case 8: {
                std::string barcode = getInput("Scan Barcode: ");
                auto product = invManager.scanBarcode(barcode);
                
                if (product) {
                    product->display();
                }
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

void handleCustomerManagement(CustomerManager& customerManager) {
    try {
        Utils::clearScreen();
        std::cout << "\n========== 👥 CUSTOMER MANAGEMENT ==========" << std::endl;
        std::cout << "1. View All Customers" << std::endl;
        std::cout << "2. Search Customer" << std::endl;
        std::cout << "3. Add New Customer" << std::endl;
        std::cout << "4. Update Customer" << std::endl;
        std::cout << "5. View Customer Details & History" << std::endl;
        std::cout << "6. Add Customer Remark/Note" << std::endl;
        std::cout << "7. View by Segment (VIP, Premium, etc.)" << std::endl;
        std::cout << "8. 🤖 Auto-Update All Segments" << std::endl;
        std::cout << "9. 📊 View Segment Statistics" << std::endl;
        std::cout << "10. ⚠️ Customers Needing Attention" << std::endl;
        std::cout << "0. Back to Main Menu" << std::endl;
        std::cout << "============================================" << std::endl;
        
        int choice = getIntInput("Enter your choice: ", 0, 10);
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                auto customers = customerManager.getAllCustomers();
                customerManager.displayCustomers(customers);
                Utils::pause();
                break;
            }
            
            case 2: {
                std::string searchTerm = getInput("Search (name/email/phone): ");
                auto customers = customerManager.searchCustomers(searchTerm);
                customerManager.displayCustomers(customers);
                Utils::pause();
                break;
            }
            
            case 3: {
                std::cout << "\n=== Add New Customer ===" << std::endl;
                std::string name = getInput("Full Name: ");
                std::string email = getInput("Email: ");
                std::string phone = getInput("Phone (optional): ");
                std::string remarks = getInput("Initial Remarks (optional): ");
                
                customerManager.createCustomer(name, email, phone, remarks);
                std::cout << "\n💡 Note: Customer starts as 'New' and will auto-update" << std::endl;
                std::cout << "         to VIP/Premium/Regular based on spending!" << std::endl;
                Utils::pause();
                break;
            }
            
            case 4: {
                int customerId = getIntInput("Customer ID to update: ", 1);
                
                auto customer = customerManager.getCustomer(customerId);
                if (!customer) {
                    std::cerr << "❌ Customer not found!" << std::endl;
                    Utils::pause();
                    break;
                }
                
                customer->display();
                
                std::cout << "\n=== Update Customer ===" << std::endl;
                std::cout << "Press Enter to keep current value" << std::endl;
                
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
                int customerId = getIntInput("Customer ID: ", 1);
                customerManager.viewCustomerPurchaseHistory(customerId);
                Utils::pause();
                break;
            }
            
            case 6: {
                int customerId = getIntInput("Customer ID: ", 1);
                auto customer = customerManager.getCustomer(customerId);
                if (!customer) {
                    std::cerr << "❌ Customer not found!" << std::endl;
                    Utils::pause();
                    break;
                }
                
                customer->display();
                
                std::string remark = getInput("\nEnter new remark/note: ");
                if (!remark.empty()) {
                    customerManager.addCustomerRemark(customerId, remark);
                    std::cout << "✅ Remark added! This will be saved with timestamp." << std::endl;
                }
                Utils::pause();
                break;
            }
            
            case 7: {
                std::cout << "\n=== Select Segment ===" << std::endl;
                std::cout << "1. VIP (⭐ Top customers $20,000+)" << std::endl;
                std::cout << "2. Premium (✨ Good customers $5,000+)" << std::endl;
                std::cout << "3. Regular (Standard customers $500+)" << std::endl;
                std::cout << "4. New (First-time buyers)" << std::endl;
                std::cout << "5. At-Risk (⚠️ Inactive 90+ days)" << std::endl;
                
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
                std::cout << "\n🤖 AUTO-UPDATING ALL CUSTOMER SEGMENTS..." << std::endl;
                std::cout << "This will automatically update customer segments based on:" << std::endl;
                std::cout << "  - VIP: $20,000+ total spending" << std::endl;
                std::cout << "  - Premium: $5,000-$19,999 spending" << std::endl;
                std::cout << "  - Regular: $500-$4,999 spending" << std::endl;
                std::cout << "  - At-Risk: No purchase in 90+ days" << std::endl;
                std::cout << "\nRemarks will be auto-generated for each customer." << std::endl;
                
                std::string confirm = getInput("\nProceed? (yes/no): ");
                if (confirm == "yes" || confirm == "y" || confirm == "YES") {
                    int updated = customerManager.autoUpdateAllSegments();
                    std::cout << "\n🎉 Done! " << updated << " customers updated." << std::endl;
                } else {
                    std::cout << "Cancelled." << std::endl;
                }
                Utils::pause();
                break;
            }
            
            case 9: {
                customerManager.displaySegmentStatistics();
                Utils::pause();
                break;
            }
            
            case 10: {
                std::cout << "\n⚠️  CUSTOMERS NEEDING ATTENTION" << std::endl;
                std::cout << "Showing At-Risk customers and New customers without 2nd purchase:\n" << std::endl;
                auto customers = customerManager.getCustomersNeedingAttention();
                customerManager.displayCustomers(customers);
                
                if (!customers.empty()) {
                    std::cout << "\n💡 Recommended Actions:" << std::endl;
                    std::cout << "   - At-Risk customers: Send win-back offer" << std::endl;
                    std::cout << "   - New customers: Send 2nd purchase coupon" << std::endl;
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

void handleSalesProcessing(SalesModule& salesModule) {
    try {
        Utils::clearScreen();
        std::cout << "\n========== SALES PROCESSING ==========" << std::endl;
        std::cout << "1. Add Item to Cart (by Barcode)" << std::endl;
        std::cout << "2. Add Item to Cart (by ID)" << std::endl;
        std::cout << "3. View Cart" << std::endl;
        std::cout << "4. Remove Item from Cart" << std::endl;
        std::cout << "5. Update Item Quantity" << std::endl;
        std::cout << "6. Apply Percentage Discount" << std::endl;
        std::cout << "7. Apply Fixed Discount" << std::endl;
        std::cout << "8. Apply Coupon" << std::endl;
        std::cout << "9. Checkout" << std::endl;
        std::cout << "10. Clear Cart" << std::endl;
        std::cout << "0. Back to Main Menu" << std::endl;
        std::cout << "=======================================" << std::endl;
        
        int choice = getIntInput("Enter your choice: ", 0, 10);
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                std::string barcode = getInput("Scan/Enter Barcode: ");
                int quantity = getIntInput("Quantity: ", 1, 10000);
                salesModule.addToCart(barcode, quantity);
                Utils::pause();
                break;
            }
            
            case 2: {
                int productId = getIntInput("Product ID: ", 1);
                int quantity = getIntInput("Quantity: ", 1, 10000);
                salesModule.addToCartById(productId, quantity);
                Utils::pause();
                break;
            }
            
            case 3:
                salesModule.displayCart();
                Utils::pause();
                break;
                
            case 4: {
                salesModule.displayCart();
                int index = getIntInput("Item number to remove: ", 1) - 1;
                salesModule.removeFromCart(index);
                Utils::pause();
                break;
            }
            
            case 5: {
                salesModule.displayCart();
                int index = getIntInput("Item number: ", 1) - 1;
                int quantity = getIntInput("New quantity: ", 0, 10000);
                salesModule.updateCartItemQuantity(index, quantity);
                Utils::pause();
                break;
            }
            
            case 6: {
                double percentage = getDoubleInput("Discount Percentage: ", 0.0, 100.0);
                salesModule.applyPercentageDiscount(percentage);
                salesModule.displayCart();
                Utils::pause();
                break;
            }
            
            case 7: {
                double amount = getDoubleInput("Discount Amount: ");
                salesModule.applyFixedDiscount(amount);
                salesModule.displayCart();
                Utils::pause();
                break;
            }
            
            case 8: {
                std::string couponCode = getInput("Coupon Code: ");
                salesModule.applyCoupon(couponCode);
                salesModule.displayCart();
                Utils::pause();
                break;
            }
            
            case 9: {
                salesModule.displayCart();
                
                if (salesModule.getTotal() <= 0) {
                    std::cerr << "Error: Cart is empty or invalid" << std::endl;
                    Utils::pause();
                    break;
                }
                
                // CUSTOMER SELECTION
                std::cout << "\n========== SELECT CUSTOMER ==========" << std::endl;
                std::cout << "💡 TIP: Link customers to track loyalty points!" << std::endl;
                std::cout << "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                std::cout << "1. 🔍 Existing Customer (Search/Select)" << std::endl;
                std::cout << "   → Earn loyalty points" << std::endl;
                std::cout << "   → Track purchase history" << std::endl;
                std::cout << "\n2. ➕ New Customer (Quick Add)" << std::endl;
                std::cout << "   → Create customer account" << std::endl;
                std::cout << "   → Start earning points immediately" << std::endl;
                std::cout << "\n3. 👤 Walk-in Member (Quick Register)" << std::endl;
                std::cout << "   → Customer wants loyalty points tracked" << std::endl;
                std::cout << "   → Capture basic info (name, phone, email)" << std::endl;
                std::cout << "   → Earn points from this purchase" << std::endl;
                std::cout << "\n4. 👥 Walk-in Guest (Anonymous)" << std::endl;
                std::cout << "   → No customer record needed" << std::endl;
                std::cout << "   → No points earned" << std::endl;
                std::cout << "   → Faster checkout" << std::endl;
                std::cout << "=====================================" << std::endl;
                
                int customerChoice = getIntInput("Select option: ", 1, 4);
                int customerId = 0;  // 0 for walk-in guest
                
                if (customerChoice == 1) {
                    // EXISTING CUSTOMER
                    std::cout << "\nSearch Customer:" << std::endl;
                    std::cout << "1. By Customer ID" << std::endl;
                    std::cout << "2. By Name (Search)" << std::endl;
                    std::cout << "3. View All Customers" << std::endl;
                    
                    int searchChoice = getIntInput("Select option: ", 1, 3);
                    
                    if (searchChoice == 1) {
                        // By ID
                        customerId = getIntInput("Enter Customer ID: ", 1);
                        // Verify customer exists
                        try {
                            Database* db = Database::getInstance();
                            auto pstmt = db->prepareStatement("SELECT customer_id, name FROM customers WHERE customer_id = ? AND is_active = TRUE");
                            pstmt->setInt(1, customerId);
                            auto res = pstmt->executeQuery();
                            if (res && res->next()) {
                                std::cout << "✓ Customer found: " << res->getString("name") << std::endl;
                            } else {
                                std::cerr << "✗ Customer ID not found. Using walk-in instead." << std::endl;
                                customerId = 0;
                            }
                        } catch (...) {
                            std::cerr << "Error verifying customer" << std::endl;
                            customerId = 0;
                        }
                    } else if (searchChoice == 2) {
                        // By Name
                        std::string searchName = getInput("Enter customer name (partial match): ");
                        try {
                            Database* db = Database::getInstance();
                            auto pstmt = db->prepareStatement("SELECT customer_id, name, phone FROM customers WHERE name LIKE ? AND is_active = TRUE LIMIT 10");
                            pstmt->setString(1, "%" + searchName + "%");
                            auto res = pstmt->executeQuery();
                            
                            std::cout << "\n--- Search Results ---" << std::endl;
                            bool found = false;
                            while (res && res->next()) {
                                found = true;
                                std::cout << "ID: " << res->getInt("customer_id") 
                                         << " | Name: " << res->getString("name")
                                         << " | Phone: " << res->getString("phone") << std::endl;
                            }
                            
                            if (found) {
                                customerId = getIntInput("Enter Customer ID to select: ", 1);
                            } else {
                                std::cout << "No customers found. Using walk-in." << std::endl;
                                customerId = 0;
                            }
                        } catch (...) {
                            std::cerr << "Error searching customers" << std::endl;
                            customerId = 0;
                        }
                    } else {
                        // View All
                        CustomerManager tempCM(currentUser);
                        auto customers = tempCM.getAllCustomers();
                        tempCM.displayCustomers(customers);
                        customerId = getIntInput("Enter Customer ID to select (or 0 for walk-in): ", 0);
                    }
                    
                } else if (customerChoice == 2) {
                    // NEW CUSTOMER (Quick Add)
                    std::cout << "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                    std::cout << "   ➕ QUICK ADD NEW CUSTOMER" << std::endl;
                    std::cout << "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                    std::string name = getInput("Customer Name: ");
                    std::string phone = getInput("Phone Number: ");
                    std::string email = getInput("Email (optional, press Enter to skip): ");
                    
                    CustomerManager tempCM(currentUser);
                    customerId = tempCM.addCustomer(name, email.empty() ? "no-email@unknown.com" : email, phone, "");
                    
                    if (customerId > 0) {
                        std::cout << "✓ New customer added successfully! ID: " << customerId << std::endl;
                        std::cout << "✓ Customer will earn loyalty points from this purchase!" << std::endl;
                    } else {
                        std::cerr << "✗ Failed to add customer. Proceeding as walk-in guest." << std::endl;
                        customerId = 0;
                    }
                    
                } else if (customerChoice == 3) {
                    // WALK-IN MEMBER (Quick Register)
                    std::cout << "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                    std::cout << "   👤 WALK-IN MEMBER REGISTRATION" << std::endl;
                    std::cout << "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                    std::cout << "💡 Capture customer info to track loyalty points" << std::endl;
                    std::cout << std::endl;
                    
                    std::string name = getInput("Customer Name: ");
                    if (name.empty()) {
                        std::cerr << "✗ Name is required. Proceeding as walk-in guest." << std::endl;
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
                        customerId = tempCM.addCustomer(name, finalEmail, phone, "Walk-in member");
                        
                        if (customerId > 0) {
                            std::cout << "\n✓ Walk-in member registered successfully! ID: " << customerId << std::endl;
                            std::cout << "✓ Customer will earn loyalty points from this purchase!" << std::endl;
                            std::cout << "✓ They can return and provide ID: " << customerId << " for future purchases" << std::endl;
                        } else {
                            std::cerr << "✗ Failed to register walk-in member. Proceeding as walk-in guest." << std::endl;
                            customerId = 0;
                        }
                    }
                    
                } else {
                    // WALK-IN GUEST (Anonymous)
                    std::cout << "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                    std::cout << "   👥 WALK-IN GUEST (ANONYMOUS)" << std::endl;
                    std::cout << "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" << std::endl;
                    customerId = 0;
                    std::cout << "✓ Proceeding without customer record" << std::endl;
                    std::cout << "⚠️  Note: No loyalty points will be accumulated" << std::endl;
                }
                
                // PAYMENT
                std::cout << "\nPayment Method:" << std::endl;
                std::cout << "1. Cash" << std::endl;
                std::cout << "2. Card" << std::endl;
                std::cout << "3. Mobile" << std::endl;
                std::cout << "4. Check" << std::endl;
                
                int methodChoice = getIntInput("Select: ", 1, 4);
                PaymentMethod method;
                
                switch (methodChoice) {
                    case 1: method = PaymentMethod::CASH; break;
                    case 2: method = PaymentMethod::CARD; break;
                    case 3: method = PaymentMethod::MOBILE; break;
                    case 4: method = PaymentMethod::CHECK; break;
                    default: method = PaymentMethod::CASH; break;
                }
                
                double payment = getDoubleInput("Payment Amount: ");
                
                if (salesModule.checkout(customerId, method, payment)) {
                    std::cout << "\n✓ Transaction completed successfully!" << std::endl;
                    if (customerId > 0) {
                        std::cout << "✓ Customer totals and segment updated automatically!" << std::endl;
                    }
                }
                
                Utils::pause();
                break;
            }
            
            case 10:
                salesModule.clearCart();
                std::cout << "Cart cleared!" << std::endl;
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
}

void handleReporting(ReportingModule& reportingModule) {
    try {
        Utils::clearScreen();
        std::cout << "\n========== REPORTING MODULE ==========" << std::endl;
        std::cout << "1. Sales Summary Report" << std::endl;
        std::cout << "2. Inventory Report" << std::endl;
        std::cout << "3. Low Stock Report" << std::endl;
        std::cout << "4. Employee Performance Report" << std::endl;
        std::cout << "5. Daily Sales Report" << std::endl;
        std::cout << "6. Monthly Sales Report" << std::endl;
        std::cout << "7. Product Performance Report" << std::endl;
        std::cout << "0. Back to Main Menu" << std::endl;
        std::cout << "=======================================" << std::endl;
        
        int choice = getIntInput("Enter your choice: ", 0, 7);
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                reportingModule.generateSalesSummary(startDate, endDate);
                Utils::pause();
                break;
            }
            
            case 2:
                reportingModule.generateInventoryReport();
                Utils::pause();
                break;
                
            case 3:
                reportingModule.generateLowStockReport();
                Utils::pause();
                break;
                
            case 4: {
                std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                reportingModule.generateEmployeePerformanceReport(startDate, endDate);
                Utils::pause();
                break;
            }
            
            case 5: {
                std::string date = getInput("Date (YYYY-MM-DD): ");
                reportingModule.generateDailySalesReport(date);
                Utils::pause();
                break;
            }
            
            case 6: {
                int month = getIntInput("Month (1-12): ", 1, 12);
                int year = getIntInput("Year: ", 2000, 2100);
                reportingModule.generateMonthlySalesReport(month, year);
                Utils::pause();
                break;
            }
            
            case 7: {
                std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                reportingModule.generateProductPerformanceReport(startDate, endDate);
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

void handleAIFeatures(User* currentUser) {
    try {
        Utils::clearScreen();
        std::cout << "\n========== 🤖 AI FEATURES ==========" << std::endl;
        std::cout << "1. Product Recommendations" << std::endl;
        std::cout << "2. Inventory Forecasting" << std::endl;
        std::cout << "3. Sales Analytics & Trends" << std::endl;
        std::cout << "4. Analytics Dashboard" << std::endl;
        std::cout << "0. Back to Main Menu" << std::endl;
        std::cout << "=======================================" << std::endl;
        
        int choice = getIntInput("Enter your choice: ", 0, 4);
        
        switch (choice) {
            case 0:
                return;
                
            case 1: {
                // AI Product Recommendations
                AIRecommendations aiRec(currentUser);
                
                Utils::clearScreen();
                std::cout << "\n=== Product Recommendations ===" << std::endl;
                std::cout << "1. Personalized for Customer" << std::endl;
                std::cout << "2. Frequently Bought Together" << std::endl;
                std::cout << "3. Trending Products" << std::endl;
                std::cout << "4. Similar Products" << std::endl;
                std::cout << "0. Back" << std::endl;
                
                int recChoice = getIntInput("Choice: ", 0, 4);
                
                switch (recChoice) {
                    case 1: {
                        int customerId = getIntInput("Customer ID: ", 1);
                        auto recs = aiRec.getPersonalizedRecommendations(customerId, 5);
                        aiRec.displayRecommendations(recs);
                        Utils::pause();
                        break;
                    }
                    case 2: {
                        int productId = getIntInput("Product ID: ", 1);
                        auto recs = aiRec.getFrequentlyBoughtTogether(productId, 5);
                        aiRec.displayRecommendations(recs);
                        Utils::pause();
                        break;
                    }
                    case 3: {
                        int days = getIntInput("Days back (7-90): ", 7, 90);
                        auto recs = aiRec.getTrendingProducts(days, 10);
                        aiRec.displayRecommendations(recs);
                        Utils::pause();
                        break;
                    }
                    case 4: {
                        int productId = getIntInput("Product ID: ", 1);
                        auto recs = aiRec.getSimilarProducts(productId, 5);
                        aiRec.displayRecommendations(recs);
                        Utils::pause();
                        break;
                    }
                }
                break;
            }
            
            case 2: {
                // AI Inventory Forecasting
                AIForecasting aiForec(currentUser);
                
                Utils::clearScreen();
                std::cout << "\n=== Inventory Forecasting ===" << std::endl;
                std::cout << "1. Forecast Single Product" << std::endl;
                std::cout << "2. Reorder Recommendations" << std::endl;
                std::cout << "3. Critical Stock Alerts" << std::endl;
                std::cout << "4. Predict Stockout Date" << std::endl;
                std::cout << "0. Back" << std::endl;
                
                int forecChoice = getIntInput("Choice: ", 0, 4);
                
                switch (forecChoice) {
                    case 1: {
                        int productId = getIntInput("Product ID: ", 1);
                        auto forecast = aiForec.forecastDemand(productId, 30);
                        std::vector<ForecastResult> forecasts = {forecast};
                        aiForec.displayForecast(forecasts);
                        Utils::pause();
                        break;
                    }
                    case 2: {
                        auto forecasts = aiForec.getReorderRecommendations();
                        aiForec.displayForecast(forecasts);
                        Utils::pause();
                        break;
                    }
                    case 3: {
                        auto alerts = aiForec.getCriticalStockAlerts();
                        aiForec.displayForecast(alerts);
                        Utils::pause();
                        break;
                    }
                    case 4: {
                        int productId = getIntInput("Product ID: ", 1);
                        std::string prediction = aiForec.predictStockoutDate(productId);
                        std::cout << "\nStockout Prediction: " << prediction << std::endl;
                        Utils::pause();
                        break;
                    }
                }
                break;
            }
            
            case 3: {
                // AI Sales Analytics
                AIAnalytics aiAnalytics(currentUser);
                
                Utils::clearScreen();
                std::cout << "\n=== Sales Analytics ===" << std::endl;
                std::cout << "1. Sales Trend Analysis" << std::endl;
                std::cout << "2. Predict Next Period Sales" << std::endl;
                std::cout << "3. Customer Segment Analysis" << std::endl;
                std::cout << "4. Top Products" << std::endl;
                std::cout << "5. Underperforming Products" << std::endl;
                std::cout << "0. Back" << std::endl;
                
                int analyticsChoice = getIntInput("Choice: ", 0, 5);
                
                switch (analyticsChoice) {
                    case 1: {
                        std::string startDate = getInput("Start Date (YYYY-MM-DD): ");
                        std::string endDate = getInput("End Date (YYYY-MM-DD): ");
                        auto trend = aiAnalytics.analyzeSalesTrend(startDate, endDate, "Daily");
                        aiAnalytics.displayTrendAnalysis(trend);
                        Utils::pause();
                        break;
                    }
                    case 2: {
                        int daysBack = getIntInput("Days back for analysis (7-90): ", 7, 90);
                        double prediction = aiAnalytics.predictNextPeriodSales(daysBack);
                        std::cout << "\nPredicted Next Period Sales: $" 
                                  << std::fixed << std::setprecision(2) << prediction << std::endl;
                        Utils::pause();
                        break;
                    }
                    case 3: {
                        auto segments = aiAnalytics.analyzeCustomerSegments();
                        aiAnalytics.displaySegmentAnalysis(segments);
                        Utils::pause();
                        break;
                    }
                    case 4: {
                        int topN = getIntInput("How many products (1-20): ", 1, 20);
                        auto products = aiAnalytics.getTopProducts(topN);
                        
                        std::cout << "\n=== Top " << topN << " Products ===" << std::endl;
                        for (size_t i = 0; i < products.size(); i++) {
                            std::cout << (i+1) << ". " << products[i].productName 
                                      << " - $" << std::fixed << std::setprecision(2) 
                                      << products[i].revenue << " (" << products[i].performanceRating 
                                      << ")" << std::endl;
                        }
                        Utils::pause();
                        break;
                    }
                    case 5: {
                        auto products = aiAnalytics.getUnderperformingProducts(10);
                        
                        std::cout << "\n=== Underperforming Products ===" << std::endl;
                        for (size_t i = 0; i < products.size(); i++) {
                            std::cout << (i+1) << ". " << products[i].productName 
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
            
            case 4: {
                // Analytics Dashboard
                AIAnalytics aiAnalytics(currentUser);
                aiAnalytics.displayAnalyticsDashboard();
                Utils::pause();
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

std::string getInput(const std::string& prompt) {
    std::string input;
    try {
        std::cout << prompt;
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

int getIntInput(const std::string& prompt, int min, int max) {
    std::string input;
    int result;
    
    while (true) {
        try {
            std::cout << prompt;
            
            // Clear input buffer first
            if (std::cin.peek() == '\n') {
                std::cin.ignore();
            }
            
            std::getline(std::cin, input);
            input = Utils::trim(input);
            
            if (input.empty()) {
                std::cout << "⚠️  Input cannot be empty. Please try again." << std::endl;
                continue;
            }
            
            if (Utils::safeStringToInt(input, result)) {
                if (min == -1 && max == -1) {
                    return result;
                }
                if (result >= min && result <= max) {
                    return result;
                }
                std::cout << "⚠️  Please enter a valid number between " << min << " and " << max << std::endl;
                std::cout << "💡 Example: " << min << " or " << max << std::endl;
            } else {
                std::cout << "⚠️  Invalid input! Please enter NUMBERS ONLY." << std::endl;
                std::cout << "💡 Example: ";
                if (min != -1) std::cout << min; else std::cout << "123";
                std::cout << std::endl;
            }
        } catch (...) {
            std::cerr << "⚠️  Unexpected error. Please try again." << std::endl;
            std::cin.clear();
            std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
        }
    }
}

double getDoubleInput(const std::string& prompt, double min, double max) {
    std::string input;
    double result;
    
    while (true) {
        try {
            std::cout << prompt;
            
            // Clear input buffer first
            if (std::cin.peek() == '\n') {
                std::cin.ignore();
            }
            
            std::getline(std::cin, input);
            input = Utils::trim(input);
            
            if (input.empty()) {
                std::cout << "⚠️  Input cannot be empty. Please try again." << std::endl;
                continue;
            }
            
            if (Utils::safeStringToDouble(input, result)) {
                if (result >= min && result <= max) {
                    return result;
                }
                std::cout << "⚠️  Amount must be between $" << std::fixed << std::setprecision(2) 
                         << min << " and $" << max << std::endl;
                std::cout << "💡 Example: 100.50 or 1500.75" << std::endl;
            } else {
                std::cout << "⚠️  Invalid input! Please enter a DECIMAL NUMBER." << std::endl;
                std::cout << "💡 Examples: 10.50, 100.00, 2500.99" << std::endl;
            }
        } catch (...) {
            std::cerr << "⚠️  Unexpected error. Please try again." << std::endl;
            std::cin.clear();
            std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
        }
    }
}
