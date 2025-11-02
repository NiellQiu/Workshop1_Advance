#include "../include/UserManager.h"
#include "../include/AuthManager.h"
#include "../include/Utils.h"
#include <iostream>
#include <iomanip>

UserManager::UserManager(User* user) : db(nullptr), currentUser(user) {
    try {
        db = Database::getInstance();
        if (!db) {
            std::cerr << "Error: Failed to get database instance" << std::endl;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error initializing UserManager: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error initializing UserManager" << std::endl;
    }
}

UserManager::~UserManager() {
}

bool UserManager::createUser(const std::string& username, const std::string& password,
                            const std::string& email, const std::string& fullName,
                            UserRole role) {
    try {
        // Permission check
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        if (!hasManagementPermission(role)) {
            std::cerr << "Error: You don't have permission to create this user role" << std::endl;
            return false;
        }
        
        // Input validation
        if (!Utils::isValidUsername(username)) {
            std::cerr << "Error: Invalid username format (3-50 alphanumeric characters)" << std::endl;
            return false;
        }
        
        if (!AuthManager::validatePasswordStrength(password)) {
            return false;
        }
        
        if (!Utils::isValidEmail(email)) {
            std::cerr << "Error: Invalid email format" << std::endl;
            return false;
        }
        
        if (fullName.empty() || fullName.length() > 100) {
            std::cerr << "Error: Full name must be 1-100 characters" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        // Check if username already exists
        std::string checkQuery = "SELECT COUNT(*) as count FROM users WHERE username = ?";
        auto checkStmt = db->prepareStatement(checkQuery);
        if (!checkStmt) {
            std::cerr << "Error: Failed to prepare statement" << std::endl;
            return false;
        }
        
        checkStmt->setString(1, username);
        std::unique_ptr<sql::ResultSet> res(checkStmt->executeQuery());
        
        if (res && res->next() && res->getInt("count") > 0) {
            std::cerr << "Error: Username already exists" << std::endl;
            return false;
        }
        
        // Hash password
        std::string passwordHash = AuthManager::hashPassword(password);
        if (passwordHash.empty()) {
            std::cerr << "Error: Failed to hash password" << std::endl;
            return false;
        }
        
        // Insert new user
        std::string query = "INSERT INTO users (username, password_hash, email, full_name, role) "
                          "VALUES (?, ?, ?, ?, ?)";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error: Failed to prepare insert statement" << std::endl;
            return false;
        }
        
        User tempUser;
        tempUser.setRole(role);
        
        pstmt->setString(1, username);
        pstmt->setString(2, passwordHash);
        pstmt->setString(3, email);
        pstmt->setString(4, fullName);
        pstmt->setString(5, tempUser.getRoleString());
        
        int result = pstmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "User created successfully!" << std::endl;
            return true;
        }
        
        std::cerr << "Error: Failed to create user" << std::endl;
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error creating user: " << e.what() << std::endl;
        return false;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error creating user: " << e.what() << std::endl;
        return false;
    } catch (const std::exception& e) {
        std::cerr << "Error creating user: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error creating user" << std::endl;
        return false;
    }
}

bool UserManager::updateUser(int userId, const std::string& email,
                            const std::string& fullName, UserRole role) {
    try {
        if (!currentUser || !hasManagementPermission(role)) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return false;
        }
        
        if (!Utils::isValidEmail(email)) {
            std::cerr << "Error: Invalid email format" << std::endl;
            return false;
        }
        
        if (fullName.empty() || fullName.length() > 100) {
            std::cerr << "Error: Invalid full name" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        User tempUser;
        tempUser.setRole(role);
        
        std::string query = "UPDATE users SET email = ?, full_name = ?, role = ? "
                          "WHERE user_id = ?";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error: Failed to prepare statement" << std::endl;
            return false;
        }
        
        pstmt->setString(1, email);
        pstmt->setString(2, fullName);
        pstmt->setString(3, tempUser.getRoleString());
        pstmt->setInt(4, userId);
        
        int result = pstmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "User updated successfully!" << std::endl;
            return true;
        }
        
        std::cerr << "Error: User not found or not updated" << std::endl;
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error updating user: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error updating user" << std::endl;
        return false;
    }
}

bool UserManager::deleteUser(int userId) {
    try {
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return false;
        }
        
        if (userId == currentUser->getUserId()) {
            std::cerr << "Error: Cannot delete your own account" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        // Soft delete - set is_active to FALSE
        std::string query = "UPDATE users SET is_active = FALSE WHERE user_id = ?";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            std::cerr << "Error: Failed to prepare statement" << std::endl;
            return false;
        }
        
        pstmt->setInt(1, userId);
        
        int result = pstmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "User deactivated successfully!" << std::endl;
            return true;
        }
        
        std::cerr << "Error: User not found" << std::endl;
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error deleting user: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error deleting user" << std::endl;
        return false;
    }
}

std::unique_ptr<User> UserManager::getUserById(int userId) {
    try {
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return nullptr;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return nullptr;
        }
        
        std::string query = "SELECT user_id, username, email, full_name, role, is_active "
                          "FROM users WHERE user_id = ?";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return nullptr;
        }
        
        pstmt->setInt(1, userId);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res || !res->next()) {
            return nullptr;
        }
        
        auto user = std::make_unique<User>();
        user->setUserId(res->getInt("user_id"));
        user->setUsername(res->getString("username"));
        user->setEmail(res->getString("email"));
        user->setFullName(res->getString("full_name"));
        user->setRole(User::stringToRole(res->getString("role")));
        user->setIsActive(res->getBoolean("is_active"));
        
        return user;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error getting user: " << e.what() << std::endl;
        return nullptr;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error: " << e.what() << std::endl;
        return nullptr;
    } catch (...) {
        std::cerr << "Error getting user" << std::endl;
        return nullptr;
    }
}

std::unique_ptr<User> UserManager::getUserByUsername(const std::string& username) {
    try {
        if (!Utils::isValidUsername(username)) {
            return nullptr;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return nullptr;
        }
        
        std::string query = "SELECT user_id, username, email, full_name, role, is_active "
                          "FROM users WHERE username = ?";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return nullptr;
        }
        
        pstmt->setString(1, username);
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res || !res->next()) {
            return nullptr;
        }
        
        auto user = std::make_unique<User>();
        user->setUserId(res->getInt("user_id"));
        user->setUsername(res->getString("username"));
        user->setEmail(res->getString("email"));
        user->setFullName(res->getString("full_name"));
        user->setRole(User::stringToRole(res->getString("role")));
        user->setIsActive(res->getBoolean("is_active"));
        
        return user;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
        return nullptr;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error: " << e.what() << std::endl;
        return nullptr;
    } catch (...) {
        return nullptr;
    }
}

std::vector<std::unique_ptr<User>> UserManager::getAllUsers() {
    std::vector<std::unique_ptr<User>> users;
    
    try {
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return users;
        }
        
        std::string query = "SELECT user_id, username, email, full_name, role, is_active "
                          "FROM users ORDER BY role, username";
        
        auto res = db->executeQuery(query);
        
        if (!res) {
            return users;
        }
        
        while (res->next()) {
            auto user = std::make_unique<User>();
            user->setUserId(res->getInt("user_id"));
            user->setUsername(res->getString("username"));
            user->setEmail(res->getString("email"));
            user->setFullName(res->getString("full_name"));
            user->setRole(User::stringToRole(res->getString("role")));
            user->setIsActive(res->getBoolean("is_active"));
            
            users.push_back(std::move(user));
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error: " << e.what() << std::endl;
        users.clear();
    } catch (...) {
        std::cerr << "Error getting users" << std::endl;
    }
    
    return users;
}

std::vector<std::unique_ptr<User>> UserManager::getUsersByRole(UserRole role) {
    std::vector<std::unique_ptr<User>> users;
    
    try {
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return users;
        }
        
        User tempUser;
        tempUser.setRole(role);
        
        std::string query = "SELECT user_id, username, email, full_name, role, is_active "
                          "FROM users WHERE role = ? ORDER BY username";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return users;
        }
        
        pstmt->setString(1, tempUser.getRoleString());
        
        std::unique_ptr<sql::ResultSet> res(pstmt->executeQuery());
        
        if (!res) {
            return users;
        }
        
        while (res->next()) {
            auto user = std::make_unique<User>();
            user->setUserId(res->getInt("user_id"));
            user->setUsername(res->getString("username"));
            user->setEmail(res->getString("email"));
            user->setFullName(res->getString("full_name"));
            user->setRole(User::stringToRole(res->getString("role")));
            user->setIsActive(res->getBoolean("is_active"));
            
            users.push_back(std::move(user));
        }
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error: " << e.what() << std::endl;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error: " << e.what() << std::endl;
        users.clear();
    } catch (...) {
        std::cerr << "Error getting users by role" << std::endl;
    }
    
    return users;
}

bool UserManager::changePassword(int userId, const std::string& oldPassword,
                                const std::string& newPassword) {
    try {
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return false;
        }
        
        if (!AuthManager::validatePasswordStrength(newPassword)) {
            return false;
        }
        
        if (oldPassword == newPassword) {
            std::cerr << "Error: New password must be different from old password" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        // Verify old password
        std::string getQuery = "SELECT password_hash FROM users WHERE user_id = ?";
        auto getStmt = db->prepareStatement(getQuery);
        if (!getStmt) {
            return false;
        }
        
        getStmt->setInt(1, userId);
        std::unique_ptr<sql::ResultSet> res(getStmt->executeQuery());
        
        if (!res || !res->next()) {
            std::cerr << "Error: User not found" << std::endl;
            return false;
        }
        
        std::string currentHash = res->getString("password_hash");
        std::string oldHash = AuthManager::hashPassword(oldPassword);
        
        if (currentHash != oldHash) {
            std::cerr << "Error: Current password is incorrect" << std::endl;
            return false;
        }
        
        // Update password
        std::string newHash = AuthManager::hashPassword(newPassword);
        
        std::string updateQuery = "UPDATE users SET password_hash = ? WHERE user_id = ?";
        auto updateStmt = db->prepareStatement(updateQuery);
        if (!updateStmt) {
            return false;
        }
        
        updateStmt->setString(1, newHash);
        updateStmt->setInt(2, userId);
        
        int result = updateStmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "Password changed successfully!" << std::endl;
            return true;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error changing password: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error changing password" << std::endl;
        return false;
    }
}

bool UserManager::resetPassword(int userId, const std::string& newPassword) {
    try {
        if (!currentUser || (currentUser->getRole() != UserRole::SUPERADMIN && 
                            currentUser->getRole() != UserRole::ADMIN)) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return false;
        }
        
        if (!AuthManager::validatePasswordStrength(newPassword)) {
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string newHash = AuthManager::hashPassword(newPassword);
        
        std::string query = "UPDATE users SET password_hash = ? WHERE user_id = ?";
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setString(1, newHash);
        pstmt->setInt(2, userId);
        
        int result = pstmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "Password reset successfully!" << std::endl;
            return true;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error resetting password: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error resetting password" << std::endl;
        return false;
    }
}

bool UserManager::toggle2FA(int userId, bool enable) {
    try {
        if (!currentUser) {
            std::cerr << "Error: No user logged in" << std::endl;
            return false;
        }
        
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        // TODO: Implement proper TOTP 2FA
        // For now, just return success without enabling 2FA
        std::cerr << "⚠️  2FA not implemented yet!" << std::endl;
        return false;  // Disabled until proper TOTP implementation
        
        /* OLD CODE - REMOVED (insecure):
        std::string secret = enable ? AuthManager::generate2FASecret() : "";
        
        std::string query = "UPDATE users SET two_factor_enabled = ?, two_factor_secret = ? "
                          "WHERE user_id = ?";
        
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setBoolean(1, enable);
        pstmt->setString(2, secret);
        pstmt->setInt(3, userId);
        */
        
        int result = pstmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "2FA " << (enable ? "enabled" : "disabled") << " successfully!" << std::endl;
            if (enable && !secret.empty()) {
                std::cout << "2FA Secret: " << secret << std::endl;
            }
            return true;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error toggling 2FA: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error toggling 2FA" << std::endl;
        return false;
    }
}

bool UserManager::toggleUserStatus(int userId, bool active) {
    try {
        if (!currentUser || (currentUser->getRole() != UserRole::SUPERADMIN && 
                            currentUser->getRole() != UserRole::ADMIN)) {
            std::cerr << "Error: Permission denied" << std::endl;
            return false;
        }
        
        if (userId <= 0) {
            std::cerr << "Error: Invalid user ID" << std::endl;
            return false;
        }
        
        if (userId == currentUser->getUserId()) {
            std::cerr << "Error: Cannot change your own status" << std::endl;
            return false;
        }
        
        if (!db || !db->isConnected()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return false;
        }
        
        std::string query = "UPDATE users SET is_active = ? WHERE user_id = ?";
        auto pstmt = db->prepareStatement(query);
        if (!pstmt) {
            return false;
        }
        
        pstmt->setBoolean(1, active);
        pstmt->setInt(2, userId);
        
        int result = pstmt->executeUpdate();
        
        if (result > 0) {
            std::cout << "User " << (active ? "activated" : "deactivated") << " successfully!" << std::endl;
            return true;
        }
        
        return false;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Database error toggling user status: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Error toggling user status" << std::endl;
        return false;
    }
}

bool UserManager::hasManagementPermission(UserRole targetRole) {
    try {
        if (!currentUser) {
            return false;
        }
        
        UserRole currentRole = currentUser->getRole();
        
        // Superadmin can manage all roles
        if (currentRole == UserRole::SUPERADMIN) {
            return true;
        }
        
        // Admin can manage Sales Associates and Store Managers
        if (currentRole == UserRole::ADMIN) {
            if (targetRole == UserRole::SALES_ASSOCIATE || 
                targetRole == UserRole::STORE_MANAGER) {
                return true;
            }
        }
        
        return false;
    } catch (...) {
        return false;
    }
}

void UserManager::displayUsers(const std::vector<std::unique_ptr<User>>& users) {
    try {
        if (users.empty()) {
            std::cout << "\nNo users found." << std::endl;
            return;
        }
        
        std::vector<std::string> headers = {"ID", "Username", "Full Name", "Email", "Role", "Status"};
        std::vector<int> widths = {5, 20, 25, 30, 18, 10};
        
        Utils::printTableHeader(headers, widths);
        
        for (const auto& user : users) {
            if (!user) continue;
            
            std::vector<std::string> row = {
                std::to_string(user->getUserId()),
                user->getUsername(),
                user->getFullName(),
                user->getEmail(),
                user->getRoleString(),
                user->getIsActive() ? "Active" : "Inactive"
            };
            
            Utils::printTableRow(row, widths);
        }
        
        Utils::printSeparator(widths);
        std::cout << "Total users: " << users.size() << std::endl;
        
    } catch (...) {
        std::cerr << "Error displaying users" << std::endl;
    }
}
