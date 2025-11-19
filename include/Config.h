#ifndef CONFIG_H
#define CONFIG_H

#include <string>
#include <map>

/**
 * Configuration Manager
 * Handles system configuration and settings
 */
class Config {
private:
    std::map<std::string, std::string> settings;
    static Config* instance;
    
    Config();
    
public:
    static Config* getInstance();
    
    // Database settings
    std::string DB_HOST;
    std::string DB_USER;
    std::string DB_PASSWORD;
    std::string DB_NAME;
    int DB_PORT;
    
    // Security settings
    int SESSION_TIMEOUT_SECONDS;
    int MAX_LOGIN_ATTEMPTS;
    int ACCOUNT_LOCKOUT_MINUTES;
    bool REQUIRE_2FA_FOR_ADMIN;
    
    // System settings
    std::string COMPANY_NAME;
    std::string CURRENCY_SYMBOL;
    double DEFAULT_TAX_RATE;
    
    /**
     * Load configuration from file or set defaults
     */
    void loadConfig();
    
    /**
     * Save configuration to file
     */
    void saveConfig();
    
    /**
     * Get configuration value
     */
    std::string get(const std::string& key);
    
    /**
     * Set configuration value
     */
    void set(const std::string& key, const std::string& value);
};

#endif // CONFIG_H
