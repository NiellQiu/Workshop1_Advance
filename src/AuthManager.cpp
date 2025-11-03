#include "AuthManager.h"
#include "ActivityLogger.h"
#include "Utils.h"
#include "Config.h"
#include <openssl/sha.h>
#include <iostream>
#include <sstream>
#include <iomanip>
#include <ctime>

AuthManager::AuthManager() : db(nullptr), currentUser(nullptr), lastActivityTime(0) {
    try {
        db = Database::getInstance();
        if (!db) {
            std::cerr << "Error: Failed to get database instance" << std::endl;
        }
        updateLastActivity();
    } catch (const std::exception& e) {
        std::cerr << "Error initializing AuthManager: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error initializing AuthManager" << std::endl;
    }
}

AuthManager::~AuthManager() {
    try {
        logout();
    } catch (...) {
        // Suppress exceptions in destructor
    }
}

bool AuthManager::login(const std::string& username, const std::string& password) {
    try {
        // Input validation
        if (username.empty() || password.empty()) {
            std::cerr << "\nError: Username and password cannot be empty" << std::endl;
            return false;
        }
        
        if (!Utils::isValidUsername(username)) {
            std::cerr << "\nError: Invalid username format" << std::endl;
            logLoginAttempt(username, false);
            return false;
        }
        
        // Check if account is locked
        if (isAccountLocked(username)) {
            std::cerr << "\n+============================================================+" << std::endl;
            std::cerr << "|  [!] ACCOUNT LOCKED                                        |" << std::endl;
            std::cerr << "+============================================================+" << std::endl;
            std::cerr << "\nYour account is temporarily locked due to multiple failed" << std::endl;
            std::cerr << "login attempts. Please try again later or contact admin." << std::endl;
            std::cerr << "\n[*] Admin can unlock by running UNLOCK_ACCOUNT.sql" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "\nError: Database not connected" << std::endl;
            return false;
        }
        
        // Prepare query with parameterized statement to prevent SQL injection
        std::string query = "SELECT user_id, username, password_hash, email, full_name, "
                          "role, is_active, two_factor_enabled, two_factor_secret "
                          "FROM users WHERE username = ? AND is_active = TRUE";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "\nError: Failed to prepare login statement" << std::endl;
            return false;
        }
        
        pstmt->setString(1, username);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res || !res->next()) {
            std::cerr << "\n+============================================================+" << std::endl;
            std::cerr << "|  [X] LOGIN FAILED                                          |" << std::endl;
            std::cerr << "+============================================================+" << std::endl;
            std::cerr << "\nInvalid username or password" << std::endl;
            std::cerr << "\n[*] Tips:" << std::endl;
            std::cerr << "   - Default password: Admin@123 (case-sensitive!)" << std::endl;
            std::cerr << "   - Try username: danil_manager" << std::endl;
            std::cerr << "   - Check LOGIN_CREDENTIALS.txt for all accounts" << std::endl;
            logLoginAttempt(username, false);
            return false;
        }
        
        // Get stored password hash
        std::string storedHash = res->getString("password_hash");
        
        // Hash input password and compare
        std::string inputHash = hashPassword(password);
        
        // Password verification
        if (inputHash != storedHash) {
            std::cerr << "\n╔═══════════════════════════════════════════════════════════╗" << std::endl;
            std::cerr << "║  ❌ LOGIN FAILED - INCORRECT PASSWORD                   ║" << std::endl;
            std::cerr << "╚═══════════════════════════════════════════════════════════╝" << std::endl;
            std::cerr << "\nThe password you entered is incorrect." << std::endl;
            std::cerr << "\n💡 Remember:" << std::endl;
            std::cerr << "   • Default password: Admin@123" << std::endl;
            std::cerr << "   • Password is case-sensitive (A is capital!)" << std::endl;
            std::cerr << "   • @ symbol must be included" << std::endl;
            std::cerr << "\n🔍 Troubleshooting:" << std::endl;
            std::cerr << "   • If password still fails, run RESET_ALL_PASSWORDS.sql" << std::endl;
            std::cerr << "   • This resets all accounts to: Admin@123" << std::endl;
            
            // DEBUG INFO (shown in both Debug and Release for troubleshooting)
            std::cerr << "\n📋 Debug Information:" << std::endl;
            std::cerr << "   Input hash:  " << inputHash << std::endl;
            std::cerr << "   Stored hash: " << storedHash << std::endl;
            std::cerr << "   Match: " << (inputHash == storedHash ? "YES" : "NO") << std::endl;
            std::cerr << "\n   Correct hash for 'Admin@123':" << std::endl;
            std::cerr << "   e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7" << std::endl;
            
            if (storedHash != "e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7") {
                std::cerr << "\n⚠️  WARNING: Database has wrong password hash!" << std::endl;
                std::cerr << "   → Run RESET_ALL_PASSWORDS.sql in phpMyAdmin to fix!" << std::endl;
            }
            
            logLoginAttempt(username, false);
            return false;
        }
        
        // Login successful - create user object
        currentUser.reset(new User());
        if (!currentUser) {
            std::cerr << "\nError: Failed to allocate memory for user" << std::endl;
            return false;
        }
        
        currentUser->setUserId(res->getInt("user_id"));
        currentUser->setUsername(res->getString("username"));
        currentUser->setPasswordHash(storedHash);
        currentUser->setEmail(res->getString("email"));
        currentUser->setFullName(res->getString("full_name"));
        
        // Convert SQL string to UserRole string
        std::string roleStr = res->getString("role");
        currentUser->setRole(roleStr);
        
        // Update last activity
        updateLastActivity();
        
        // Log successful login
        logLoginAttempt(username, true);
        
        // Log to activity_logs table
        ActivityLogger::log(currentUser.get(), "LOGIN", 
                           "User " + username + " logged in successfully");
        
        // Reset failed login attempts
        std::string resetQuery = "UPDATE users SET failed_login_attempts = 0, "
                               "account_locked_until = NULL WHERE username = ?";
        auto resetStmt = db->prepareStatement(resetQuery);
        if (resetStmt) {
            resetStmt->setString(1, username);
            resetStmt->executeUpdate();
        }
        
        // Success message
        std::cout << "\n+============================================================+" << std::endl;
        std::cout << "|  [OK] LOGIN SUCCESSFUL                                     |" << std::endl;
        std::cout << "+============================================================+" << std::endl;
        std::cout << "\nWelcome, " << currentUser->getFullName() << "!" << std::endl;
        std::cout << "Email: " << currentUser->getEmail() << std::endl;
        std::cout << "Role: " << currentUser->getRole() << std::endl;
        std::cout << "Login time: " << Utils::getCurrentDateTime() << std::endl;
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "\n╔═══════════════════════════════════════════════════════════╗" << std::endl;
        std::cerr << "║  ❌ DATABASE ERROR DURING LOGIN                          ║" << std::endl;
        std::cerr << "╚═══════════════════════════════════════════════════════════╝" << std::endl;
        std::cerr << "\nDatabase error: " << e.what() << std::endl;
        std::cerr << "Error code: " << e.getErrorCode() << std::endl;
        return false;
    } catch (const std::exception& e) {
        std::cerr << "\nLogin error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "\nUnknown error during login" << std::endl;
        return false;
    }
}

void AuthManager::logout() {
    try {
        if (currentUser) {
            std::cout << "\n👋 Goodbye, " << currentUser->getFullName() << "!" << std::endl;
            currentUser.reset();
        }
    } catch (...) {
        std::cerr << "Error during logout" << std::endl;
    }
}

User* AuthManager::getCurrentUser() {
    return currentUser.get();
}

bool AuthManager::isLoggedIn() const {
    return currentUser != nullptr;
}

std::string AuthManager::hashPassword(const std::string& password) {
    try {
        if (password.empty()) {
            return "";
        }
        
        // Use OpenSSL SHA256
        unsigned char hash[SHA256_DIGEST_LENGTH];
        SHA256(reinterpret_cast<const unsigned char*>(password.c_str()), 
               password.length(), hash);
        
        // Convert to hex string
        std::ostringstream oss;
        for (int i = 0; i < SHA256_DIGEST_LENGTH; ++i) {
            oss << std::hex << std::setw(2) << std::setfill('0') 
                << static_cast<int>(hash[i]);
        }
        
        return oss.str();
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error hashing password: " << e.what() << std::endl;
        return "";
    } catch (...) {
        std::cerr << "Error hashing password" << std::endl;
        return "";
    }
}

bool AuthManager::validatePasswordStrength(const std::string& password) {
    // Minimum 8 characters
    if (password.length() < 8) {
        return false;
    }
    
    // Check for at least one uppercase, one lowercase, one digit, one special char
    bool hasUpper = false;
    bool hasLower = false;
    bool hasDigit = false;
    bool hasSpecial = false;
    
    for (char c : password) {
        if (std::isupper(c)) hasUpper = true;
        else if (std::islower(c)) hasLower = true;
        else if (std::isdigit(c)) hasDigit = true;
        else hasSpecial = true;
    }
    
    return hasUpper && hasLower && hasDigit && hasSpecial;
}

bool AuthManager::verifyPassword(const std::string& password, const std::string& hash) {
    try {
        if (password.empty() || hash.empty()) {
            return false;
        }
        
        return hashPassword(password) == hash;
    } catch (...) {
        return false;
    }
}

bool AuthManager::checkSessionTimeout() {
    try {
        if (!currentUser) {
            return true;
        }
        
        // Session timeout: 30 minutes (1800 seconds)
        const int sessionTimeout = 1800;
        std::time_t currentTime = std::time(nullptr);
        
        if (currentTime - lastActivityTime > sessionTimeout) {
            std::cout << "\n⏰ Session expired. Please login again." << std::endl;
            logout();
            return true;
        }
        
        return false;
    } catch (...) {
        return false;
    }
}

void AuthManager::updateLastActivity() {
    lastActivityTime = std::time(nullptr);
}

bool AuthManager::isAccountLocked(const std::string& username) {
    try {
        if (!db || !db->isConnected()) {
            return false;
        }
        
        std::string query = "SELECT account_locked_until FROM users WHERE username = ?";
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, username);
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res || !res->next()) {
            return false;
        }
        
        if (res->isNull("account_locked_until")) {
            return false;
        }
        
        std::string lockTime = res->getString("account_locked_until");
        // Check if lock time is in the future
        // For simplicity, we just check if field is not null
        return !lockTime.empty();
        
    } catch (...) {
        return false;
    }
}

void AuthManager::logLoginAttempt(const std::string& username, bool success) {
    try {
        if (!db || !db->isConnected()) {
            return;
        }
        
        if (!success) {
            // Increment failed login attempts
            std::string query = "UPDATE users SET failed_login_attempts = failed_login_attempts + 1 "
                              "WHERE username = ?";
            auto pstmt = db->prepareStatement(query);
            if (pstmt) {
                pstmt->setString(1, username);
                pstmt->executeUpdate();
            }
            
            // Check if should lock account (5 failed attempts)
            std::string checkQuery = "SELECT failed_login_attempts FROM users WHERE username = ?";
            auto checkStmt = db->prepareStatement(checkQuery);
            if (checkStmt) {
                checkStmt->setString(1, username);
                std::unique_ptr<sql::ResultSet> res(checkStmt->executeQuery());
                
                if (res && res->next()) {
                    int attempts = res->getInt("failed_login_attempts");
                    if (attempts >= 5) {
                        // Lock account for 30 minutes
                        std::string lockQuery = "UPDATE users SET account_locked_until = "
                                              "DATE_ADD(NOW(), INTERVAL 30 MINUTE) WHERE username = ?";
                        auto lockStmt = db->prepareStatement(lockQuery);
                        if (lockStmt) {
                            lockStmt->setString(1, username);
                            lockStmt->executeUpdate();
                        }
                    }
                }
            }
        }
        
        // Log to login_attempts table
        std::string logQuery = "INSERT INTO login_attempts (username, success, ip_address, attempt_time) "
                             "VALUES (?, ?, '127.0.0.1', NOW())";
        auto logStmt = db->prepareStatement(logQuery);
        if (logStmt) {
            logStmt->setString(1, username);
            logStmt->setBoolean(2, success);
            logStmt->executeUpdate();
        }
        
    } catch (...) {
        // Silently fail - logging shouldn't break authentication
    }
}

bool AuthManager::changePassword(const std::string& oldPassword, const std::string& newPassword) {
    try {
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        // Verify old password
        if (!verifyPassword(oldPassword, currentUser->getPasswordHash())) {
            std::cerr << "Error: Current password is incorrect" << std::endl;
            return false;
        }
        
        // Validate new password
        if (newPassword.length() < 8) {
            std::cerr << "Error: New password must be at least 8 characters" << std::endl;
            return false;
        }
        
        // Hash new password
        std::string newHash = hashPassword(newPassword);
        if (newHash.empty()) {
            std::cerr << "Error: Failed to hash new password" << std::endl;
            return false;
        }
        
        // Update database
        std::string query = "UPDATE users SET password_hash = ? WHERE user_id = ?";
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error: Failed to prepare update statement" << std::endl;
            return false;
        }
        
        pstmt->setString(1, newHash);
        pstmt->setInt(2, currentUser->getUserId());
        
        int rowsAffected = pstmt->executeUpdate();
        if (rowsAffected > 0) {
            currentUser->setPasswordHash(newHash);
            std::cout << "✅ Password changed successfully!" << std::endl;
            return true;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error changing password" << std::endl;
        return false;
    }
}

bool AuthManager::resetPassword(const std::string& username, const std::string& newPassword) {
    try {
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        // Check if current user is admin
        std::string role = currentUser->getRole();
        if (role != "Admin" && role != "Superadmin" && role != "Store Manager") {
            std::cerr << "Error: Only admins can reset passwords" << std::endl;
            return false;
        }
        
        // Hash new password
        std::string newHash = hashPassword(newPassword);
        if (newHash.empty()) {
            std::cerr << "Error: Failed to hash new password" << std::endl;
            return false;
        }
        
        // Update database
        std::string query = "UPDATE users SET password_hash = ?, failed_login_attempts = 0, "
                          "account_locked_until = NULL WHERE username = ?";
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error: Failed to prepare update statement" << std::endl;
            return false;
        }
        
        pstmt->setString(1, newHash);
        pstmt->setString(2, username);
        
        int rowsAffected = pstmt->executeUpdate();
        if (rowsAffected > 0) {
            std::cout << "✅ Password reset successfully for user: " << username << std::endl;
            return true;
        }
        
        std::cerr << "Error: User not found" << std::endl;
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error resetting password" << std::endl;
        return false;
    }
}
