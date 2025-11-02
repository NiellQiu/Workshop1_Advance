#ifndef AUTH_MANAGER_H
#define AUTH_MANAGER_H

#include "User.h"
#include "Database.h"
#include <string>
#include <memory>

/**
 * Authentication Manager
 * Handles user authentication, session management, and security
 */
class AuthManager {
private:
    Database* db;
    std::unique_ptr<User> currentUser;
    
public:
    AuthManager();
    ~AuthManager();
    
    /**
     * Login user with username and password
     */
    bool login(const std::string& username, const std::string& password);
    
    /**
     * Logout current user
     */
    void logout();
    
    /**
     * Get current logged-in user
     */
    User* getCurrentUser();
    
    /**
     * Check if user is logged in
     */
    bool isLoggedIn() const;
    
    /**
     * Hash password using SHA-256
     */
    static std::string hashPassword(const std::string& password);
    
    /**
     * Verify password against hash
     */
    static bool verifyPassword(const std::string& password, const std::string& hash);
    
    /**
     * Check session timeout
     */
    bool checkSessionTimeout();
    
    /**
     * Update user activity
     */
    void updateActivity();
    
    /**
     * Log user activity
     */
    void logActivity(const std::string& activityType, const std::string& description);
    
    /**
     * Log login attempt
     */
    void logLoginAttempt(const std::string& username, bool success, const std::string& ipAddress = "");
    
    /**
     * Check if account is locked due to failed attempts
     */
    bool isAccountLocked(const std::string& username);
    
    /**
     * Validate password strength
     */
    static bool validatePasswordStrength(const std::string& password);
    
    // TODO: Implement proper TOTP 2FA in future (current implementation is not secure)
    // /**
    //  * Generate 2FA secret (simplified version)
    //  */
    // static std::string generate2FASecret();
    // 
    // /**
    //  * Verify 2FA code
    //  */
    // static bool verify2FACode(const std::string& secret, const std::string& code);
};

#endif // AUTH_MANAGER_H
