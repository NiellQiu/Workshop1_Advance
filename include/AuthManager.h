#ifndef AUTHMANAGER_H
#define AUTHMANAGER_H

#include "Database.h"
#include "User.h"
#include <string>
#include <memory>
#include <ctime>

/**
 * Authentication Manager
 * Handles user login, logout, password hashing, and session management
 * 
 * Security Features:
 * - SHA-256 password hashing
 * - Account lockout after failed attempts
 * - Session timeout management
 * - Login attempt logging
 */
class AuthManager {
private:
    Database* db;
    std::unique_ptr<User> currentUser;
    std::time_t lastActivityTime;
    
    /**
     * Check if account is locked
     */
    bool isAccountLocked(const std::string& username);
    
    /**
     * Log login attempt
     */
    void logLoginAttempt(const std::string& username, bool success);
    
    /**
     * Update last activity time
     */
    void updateLastActivity();
    
public:
    AuthManager();
    ~AuthManager();
    
    /**
     * Login with username and password
     * @param username Username (case-sensitive)
     * @param password Password (case-sensitive, default: Admin@123)
     * @return true if login successful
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
     * Hash password using SHA-256 (PUBLIC STATIC for UserManager)
     * @param password Plain text password
     * @return SHA-256 hash (64 character hex string)
     */
    static std::string hashPassword(const std::string& password);
    
    /**
     * Verify password against hash
     */
    static bool verifyPassword(const std::string& password, const std::string& hash);
    
    /**
     * Validate password strength
     */
    static bool validatePasswordStrength(const std::string& password);
    
    /**
     * Update last activity time
     */
    void updateActivity();
    
    /**
     * Check if session has timed out
     */
    bool checkSessionTimeout();
    
    /**
     * Change user password
     */
    bool changePassword(const std::string& oldPassword, const std::string& newPassword);
    
    /**
     * Reset password (admin only)
     */
    bool resetPassword(const std::string& username, const std::string& newPassword);
};

#endif // AUTHMANAGER_H
