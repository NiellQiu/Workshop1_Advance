#ifndef USER_MANAGER_H
#define USER_MANAGER_H

#include "User.h"
#include "Database.h"
#include <vector>
#include <memory>

/**
 * User Manager
 * Handles user CRUD operations and role management
 */
class UserManager {
private:
    Database* db;
    User* currentUser;
    
public:
    UserManager(User* user);
    ~UserManager();
    
    /**
     * Create new user
     * Only Superadmin and Admin can create users
     */
    bool createUser(const std::string& username, const std::string& password,
                   const std::string& email, const std::string& fullName,
                   UserRole role);
    
    /**
     * Update user information
     */
    bool updateUser(int userId, const std::string& email, 
                   const std::string& fullName, UserRole role);
    
    /**
     * Deactivate user (soft delete - set inactive)
     */
    bool deactivateUser(int userId);
    
    /**
     * Hard delete user (permanent removal - WARNING: deletes all related data)
     */
    bool hardDeleteUser(int userId);
    
    /**
     * Get current user (admin performing the action)
     */
    User* getCurrentUser() const;
    
    /**
     * Get user by ID
     */
    std::unique_ptr<User> getUserById(int userId);
    
    /**
     * Get password hash for a user (for verification purposes)
     */
    std::string getUserPasswordHash(int userId);
    
    /**
     * Get user by username
     */
    std::unique_ptr<User> getUserByUsername(const std::string& username);
    
    /**
     * Get all users
     */
    std::vector<std::unique_ptr<User>> getAllUsers();
    
    /**
     * Get users by role
     */
    std::vector<std::unique_ptr<User>> getUsersByRole(UserRole role);
    
    /**
     * Change user password
     */
    bool changePassword(int userId, const std::string& oldPassword, 
                       const std::string& newPassword);
    
    /**
     * Reset user password (admin action)
     */
    bool resetPassword(int userId, const std::string& newPassword);
    
    /**
     * Enable/Disable 2FA for user
     */
    bool toggle2FA(int userId, bool enable);
    
    /**
     * Activate/Deactivate user account
     */
    bool toggleUserStatus(int userId, bool active);
    
    /**
     * Unlock user account (clear failed login attempts and lock time)
     */
    bool unlockUserAccount(int userId);
    
    /**
     * Check if current user has permission to manage target user
     */
    bool hasManagementPermission(UserRole targetRole);
    
    /**
     * Display all users in a formatted table
     */
    void displayUsers(const std::vector<std::unique_ptr<User>>& users);
};

#endif // USER_MANAGER_H
