#ifndef UTILS_H
#define UTILS_H

#include <string>
#include <vector>

/**
 * Utility Functions
 * Provides common utility functions with robust error handling
 */
namespace Utils {
    /**
     * Validate numeric input (prevents bad input errors)
     */
    bool isValidNumber(const std::string& str);
    
    /**
     * Validate integer input
     */
    bool isValidInteger(const std::string& str);
    
    /**
     * Validate double input with range checking
     */
    bool isValidDouble(const std::string& str, double min = 0.0, double max = 999999.99);
    
    /**
     * Safe string to integer conversion with error handling
     */
    bool safeStringToInt(const std::string& str, int& result);
    
    /**
     * Safe string to double conversion with error handling
     */
    bool safeStringToDouble(const std::string& str, double& result);
    
    /**
     * Validate email format
     */
    bool isValidEmail(const std::string& email);
    
    /**
     * Validate username (alphanumeric, underscore, 3-50 chars)
     */
    bool isValidUsername(const std::string& username);
    
    /**
     * Validate barcode format
     */
    bool isValidBarcode(const std::string& barcode);
    
    /**
     * Validate date format (YYYY-MM-DD)
     */
    bool isValidDate(const std::string& date);
    
    /**
     * Validate phone number
     */
    bool isValidPhoneNumber(const std::string& phone);
    
    /**
     * Sanitize string input (prevent SQL injection)
     */
    std::string sanitizeInput(const std::string& input);
    
    /**
     * Trim whitespace from string
     */
    std::string trim(const std::string& str);
    
    /**
     * Convert string to uppercase
     */
    std::string toUpperCase(const std::string& str);
    
    /**
     * Convert string to lowercase
     */
    std::string toLowerCase(const std::string& str);
    
    /**
     * Get current date in YYYY-MM-DD format
     */
    std::string getCurrentDate();
    
    /**
     * Get current datetime in YYYY-MM-DD HH:MM:SS format
     */
    std::string getCurrentDateTime();
    
    /**
     * Format currency
     */
    std::string formatCurrency(double amount);
    
    /**
     * Format percentage
     */
    std::string formatPercentage(double value);
    
    /**
     * Clear console screen (cross-platform)
     */
    void clearScreen();
    
    /**
     * Pause and wait for user input
     */
    void pause();
    
    /**
     * Get secure password input (hide characters)
     */
    std::string getPasswordInput();
    
    /**
     * Split string by delimiter
     */
    std::vector<std::string> split(const std::string& str, char delimiter);
    
    /**
     * Generate random alphanumeric string
     */
    std::string generateRandomString(int length);
    
    /**
     * Safe memory allocation check
     */
    template<typename T>
    bool safeAllocate(T*& ptr, size_t size) {
        try {
            ptr = new(std::nothrow) T[size];
            return ptr != nullptr;
        } catch (const std::bad_alloc&) {
            ptr = nullptr;
            return false;
        }
    }
    
    /**
     * Display formatted table header
     */
    void printTableHeader(const std::vector<std::string>& headers, 
                         const std::vector<int>& widths);
    
    /**
     * Display formatted table row
     */
    void printTableRow(const std::vector<std::string>& values, 
                      const std::vector<int>& widths);
    
    /**
     * Display separator line
     */
    void printSeparator(const std::vector<int>& widths);
}

#endif // UTILS_H
