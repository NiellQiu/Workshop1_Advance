#include "AuthManager.h"
#include "Utils.h"
#include "Config.h"
#include <openssl/sha.h>
#include <iostream>
#include <sstream>
#include <iomanip>
#include <ctime>

AuthManager::AuthManager() : db(nullptr), currentUser(nullptr) {
    try {
        db = Database::getInstance();
        if (!db) {
            std::cerr << "Error: Failed to get database instance" << std::endl;
        }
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
            std::cerr << "Error: Username and password cannot be empty" << std::endl;
            return false;
        }
        
        if (!Utils::isValidUsername(username)) {
            std::cerr << "Error: Invalid username format" << std::endl;
            logLoginAttempt(username, false);
            return false;
        }
        
        // Check if account is locked
        if (isAccountLocked(username)) {
            std::cerr << "Error: Account is locked due to multiple failed login attempts" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        // Prepare query with parameterized statement to prevent SQL injection
        std::string query = "SELECT user_id, username, password_hash, email, full_name, "
                          "role, is_active, two_factor_enabled, two_factor_secret "
                          "FROM users WHERE username = ? AND is_active = TRUE";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error: Failed to prepare login statement" << std::endl;
            return false;
        }
        
        pstmt->setString(1, username);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res || !res->next()) {
            std::cerr << "Error: Invalid username or password" << std::endl;
            logLoginAttempt(username, false);
            return false;
        }
        
        // Get stored password hash
        std::string storedHash = res->getString("password_hash");
        
        // Hash input password and compare
        std::string inputHash = hashPassword(password);
        
        // DEBUG: Show hash comparison (comment out in production)
        #ifdef _DEBUG
        std::cout << "[DEBUG] Input password: " << password << std::endl;
        std::cout << "[DEBUG] Input hash:     " << inputHash << std::endl;
        std::cout << "[DEBUG] Stored hash:    " << storedHash << std::endl;
        std::cout << "[DEBUG] Match: " << (inputHash == storedHash ? "YES" : "NO") << std::endl;
        #endif
        
        if (inputHash != storedHash) {
            std::cerr << "Error: Invalid username or password" << std::endl;
            std::cerr << "Hint: Default password is 'Admin@123' (case-sensitive)" << std::endl;
            logLoginAttempt(username, false);
            return false;
        }
        
        // Create user object
        currentUser.reset(new User());
        if (!currentUser) {
            std::cerr << "Error: Failed to allocate memory for user" << std::endl;
            return false;
        }
        
        currentUser->setUserId(res->getInt("user_id"));
        currentUser->setUsername(res->getString("username"));
        currentUser->setPasswordHash(storedHash);
        currentUser->setEmail(res->getString("email"));
        currentUser->setFullName(res->getString("full_name"));
        currentUser->setRole(User::stringToRole(res->getString("role")));
        currentUser->setIsActive(true);
        // TODO: Implement proper TOTP 2FA
        // currentUser->setTwoFactorEnabled(res->getBoolean("two_factor_enabled"));
        
        // Update last login and activity
        std::time_t now = std::time(nullptr);
        currentUser->setLastLogin(now);
        currentUser->setLastActivity(now);
        
        // Update last_login in database
        std::string updateQuery = "UPDATE users SET last_login = NOW() WHERE user_id = ?";
        auto updateStmt = db->prepareStatement(updateQuery);
        if (updateStmt) {
            updateStmt->setInt(1, currentUser->getUserId());
            updateStmt->executeUpdate();
        }
        
        // Log successful login
        logLoginAttempt(username, true);
        logActivity("LOGIN", "User logged in successfully");
        
        std::cout << "\nLogin successful! Welcome, " << currentUser->getFullName() << std::endl;
        std::cout << "Role: " << currentUser->getRoleString() << std::endl;
        
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error during login: " << e.what() << std::endl;
        return false;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error during login: " << e.what() << std::endl;
        return false;
    } catch (const std::exception& e) {
        std::cerr << "Error during login: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error during login" << std::endl;
        return false;
    }
}

void AuthManager::logout() {
    try {
        if (currentUser) {
            logActivity("LOGOUT", "User logged out");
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
        
        unsigned char hash[SHA256_DIGEST_LENGTH];
        SHA256(reinterpret_cast<const unsigned char*>(password.c_str()), 
               password.length(), hash);
        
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
        
        Config* config = Config::getInstance();
        if (!config) {
            return false;
        }
        
        if (currentUser->isSessionExpired(config->SESSION_TIMEOUT_SECONDS)) {
            std::cout << "\nSession expired due to inactivity. Please login again." << std::endl;
            logout();
            return true;
        }
        
        return false;
    } catch (...) {
        std::cerr << "Error checking session timeout" << std::endl;
        return false;
    }
}

void AuthManager::updateActivity() {
    try {
        if (currentUser) {
            currentUser->updateActivity();
        }
    } catch (...) {
        std::cerr << "Error updating activity" << std::endl;
    }
}

void AuthManager::logActivity(const std::string& activityType, const std::string& description) {
    try {
        if (!currentUser || !db || !db->isConnected()) {
            return;
        }
        
        std::string query = "INSERT INTO activity_logs (user_id, activity_type, description) "
                          "VALUES (?, ?, ?)";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return;
        }
        
        pstmt->setInt(1, currentUser->getUserId());
        pstmt->setString(2, activityType);
        pstmt->setString(3, description);
        
        pstmt->executeUpdate();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error logging activity: " << e.what() << std::endl;
    } catch (...) {
        // Don't crash on logging errors
    }
}

void AuthManager::logLoginAttempt(const std::string& username, bool success, 
                                 const std::string& ipAddress) {
    try {
        if (!db || !db->isConnected()) {
            return;
        }
        
        std::string query = "INSERT INTO login_attempts (username, success, ip_address) "
                          "VALUES (?, ?, ?)";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return;
        }
        
        pstmt->setString(1, username);
        pstmt->setBoolean(2, success);
        pstmt->setString(3, ipAddress.empty() ? "127.0.0.1" : ipAddress);
        
        pstmt->executeUpdate();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error logging login attempt: " << e.what() << std::endl;
    } catch (...) {
        // Don't crash on logging errors
    }
}

bool AuthManager::isAccountLocked(const std::string& username) {
    try {
        if (!db || !db->isConnected()) {
            return false;
        }
        
        Config* config = Config::getInstance();
        if (!config) {
            return false;
        }
        
        // Check failed attempts in last 30 minutes
        std::string query = "SELECT COUNT(*) as failed_count FROM login_attempts "
                          "WHERE username = ? AND success = FALSE "
                          "AND attempt_time > DATE_SUB(NOW(), INTERVAL 30 MINUTE)";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, username);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (res && res->next()) {
            int failedCount = res->getInt("failed_count");
            return failedCount >= config->MAX_LOGIN_ATTEMPTS;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error checking account lock: " << e.what() << std::endl;
        return false;
    } catch (...) {
        return false;
    }
}

bool AuthManager::validatePasswordStrength(const std::string& password) {
    try {
        if (password.length() < 8) {
            std::cerr << "Password must be at least 8 characters long" << std::endl;
            return false;
        }
        
        if (password.length() > 128) {
            std::cerr << "Password is too long (max 128 characters)" << std::endl;
            return false;
        }
        
        bool hasUpper = false, hasLower = false, hasDigit = false, hasSpecial = false;
        
        for (char c : password) {
            if (std::isupper(c)) hasUpper = true;
            else if (std::islower(c)) hasLower = true;
            else if (std::isdigit(c)) hasDigit = true;
            else if (std::ispunct(c)) hasSpecial = true;
        }
        
        if (!hasUpper) {
            std::cerr << "Password must contain at least one uppercase letter" << std::endl;
            return false;
        }
        
        if (!hasLower) {
            std::cerr << "Password must contain at least one lowercase letter" << std::endl;
            return false;
        }
        
        if (!hasDigit) {
            std::cerr << "Password must contain at least one digit" << std::endl;
            return false;
        }
        
        if (!hasSpecial) {
            std::cerr << "Password must contain at least one special character" << std::endl;
            return false;
        }
        
        return true;
    } catch (...) {
        std::cerr << "Error validating password strength" << std::endl;
        return false;
    }
}

// TODO: Implement proper TOTP 2FA in future
// Current implementation is not secure - commented out to prevent false security
/*
std::string AuthManager::generate2FASecret() {
    try {
        return Utils::generateRandomString(16);
    } catch (...) {
        std::cerr << "Error generating 2FA secret" << std::endl;
        return "";
    }
}

bool AuthManager::verify2FACode(const std::string& secret, const std::string& code) {
    // Simplified 2FA verification (in production, use TOTP algorithm)
    try {
        if (secret.empty() || code.empty()) {
            return false;
        }
        
        // This is a simplified version
        // In production, implement proper TOTP (Time-based One-Time Password)
        return code.length() == 6 && Utils::isValidInteger(code);
        
    } catch (...) {
        return false;
    }
}
*/
