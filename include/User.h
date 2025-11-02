#ifndef USER_H
#define USER_H

#include <string>
#include <ctime>

/**
 * User Role Enumeration
 */
enum class UserRole {
    SUPERADMIN,
    ADMIN,
    SALES_ASSOCIATE,
    STORE_MANAGER
};

/**
 * User Entity Class
 * Represents a system user with role-based access
 */
class User {
private:
    int userId;
    std::string username;
    std::string passwordHash;
    std::string email;
    std::string fullName;
    UserRole role;
    bool isActive;
    // TODO: Implement proper TOTP 2FA in future
    // bool twoFactorEnabled;
    // std::string twoFactorSecret;
    std::time_t lastLogin;
    std::time_t lastActivity;
    
public:
    User();
    User(int id, const std::string& uname, const std::string& email, 
         const std::string& fname, UserRole role);
    
    // Getters
    int getUserId() const { return userId; }
    std::string getUsername() const { return username; }
    std::string getPasswordHash() const { return passwordHash; }
    std::string getEmail() const { return email; }
    std::string getFullName() const { return fullName; }
    std::string getRole() const;  // Returns string (implemented in .cpp)
    UserRole getRoleEnum() const { return role; }  // Returns enum
    bool getIsActive() const { return isActive; }
    // TODO: Implement proper TOTP 2FA
    // bool getTwoFactorEnabled() const { return twoFactorEnabled; }
    // std::string getTwoFactorSecret() const { return twoFactorSecret; }
    std::time_t getLastLogin() const { return lastLogin; }
    std::time_t getLastActivity() const { return lastActivity; }
    
    // Setters
    void setUserId(int id) { userId = id; }
    void setUsername(const std::string& uname) { username = uname; }
    void setPasswordHash(const std::string& hash) { passwordHash = hash; }
    void setEmail(const std::string& em) { email = em; }
    void setFullName(const std::string& fname) { fullName = fname; }
    void setRole(UserRole r) { role = r; }
    void setRole(const std::string& roleStr);  // Overload for SQL string
    void setIsActive(bool active) { isActive = active; }
    // TODO: Implement proper TOTP 2FA
    // void setTwoFactorEnabled(bool enabled) { twoFactorEnabled = enabled; }
    // void setTwoFactorSecret(const std::string& secret) { twoFactorSecret = secret; }
    void setLastLogin(std::time_t time) { lastLogin = time; }
    void setLastActivity(std::time_t time) { lastActivity = time; }
    
    /**
     * Get role as string (for display and SQL operations)
     */
    std::string getRole() const;
    
    /**
     * Get role as string (alias for getRole)
     */
    std::string getRoleString() const;
    
    /**
     * Convert string to UserRole
     */
    static UserRole stringToRole(const std::string& roleStr);
    
    /**
     * Check if user has permission for action
     */
    bool hasPermission(const std::string& action) const;
    
    /**
     * Update last activity timestamp
     */
    void updateActivity();
    
    /**
     * Check if session has timed out
     */
    bool isSessionExpired(int timeoutSeconds) const;
};

#endif // USER_H
