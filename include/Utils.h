#ifndef UTILS_H
#define UTILS_H

#include <string>
#include <vector>
#include <chrono>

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
     * Chart and Graph Utilities
     */
    void printBarChart(const std::string& label, double value, double maxValue, int width = 40);
    void printHorizontalBarChart(const std::vector<std::pair<std::string, double>>& data, const std::string& title, int maxWidth = 50);
    void printLineGraph(const std::vector<double>& values, const std::vector<std::string>& labels, const std::string& title, int height = 10);
    void printPercentageBar(const std::string& label, double percentage, double value, int width = 40);
    void printVerticalHistogram(const std::vector<std::pair<std::string, int>>& data, const std::string& title, int maxHeight = 15);
    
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
    
    /**
     * Format datetime for display
     */
    std::string formatDateTime(const std::chrono::system_clock::time_point& timePoint);
}

// ========================================================================
// UI DESIGN SYSTEM - Modern, Colorful, Centered Design
// ========================================================================

namespace UI {
    // ANSI Color Codes for Windows Console
    const std::string COLOR_RESET = "\033[0m";
    const std::string COLOR_BOLD = "\033[1m";
    const std::string COLOR_DIM = "\033[2m";
    
    // Foreground Colors
    const std::string COLOR_BLACK = "\033[30m";
    const std::string COLOR_RED = "\033[31m";
    const std::string COLOR_GREEN = "\033[32m";
    const std::string COLOR_YELLOW = "\033[33m";
    const std::string COLOR_BLUE = "\033[34m";
    const std::string COLOR_MAGENTA = "\033[35m";
    const std::string COLOR_CYAN = "\033[36m";
    const std::string COLOR_WHITE = "\033[37m";
    
    // Bright Colors
    const std::string COLOR_BRIGHT_BLACK = "\033[90m";
    const std::string COLOR_BRIGHT_RED = "\033[91m";
    const std::string COLOR_BRIGHT_GREEN = "\033[92m";
    const std::string COLOR_BRIGHT_YELLOW = "\033[93m";
    const std::string COLOR_BRIGHT_BLUE = "\033[94m";
    const std::string COLOR_BRIGHT_MAGENTA = "\033[95m";
    const std::string COLOR_BRIGHT_CYAN = "\033[96m";
    const std::string COLOR_BRIGHT_WHITE = "\033[97m";
    
    // Background Colors
    const std::string BG_BLACK = "\033[40m";
    const std::string BG_RED = "\033[41m";
    const std::string BG_GREEN = "\033[42m";
    const std::string BG_YELLOW = "\033[43m";
    const std::string BG_BLUE = "\033[44m";
    const std::string BG_MAGENTA = "\033[45m";
    const std::string BG_CYAN = "\033[46m";
    const std::string BG_WHITE = "\033[47m";
    
    // Box Drawing Characters - Simple ASCII
    const std::string BOX_TOP_LEFT = "+";
    const std::string BOX_TOP_RIGHT = "+";
    const std::string BOX_BOTTOM_LEFT = "+";
    const std::string BOX_BOTTOM_RIGHT = "+";
    const std::string BOX_HORIZONTAL = "=";
    const std::string BOX_VERTICAL = "|";
    const std::string BOX_VERTICAL_RIGHT = "+";
    const std::string BOX_VERTICAL_LEFT = "+";
    
    // Line Characters - Simple ASCII
    const std::string LINE_DOUBLE = "=";
    const std::string LINE_SINGLE = "-";
    const std::string LINE_HEAVY = "=";
    
    // Icons & Symbols (VS Studio Compatible - NO EMOJIS)
    const std::string ICON_SUCCESS = "[OK]";
    const std::string ICON_ERROR = "[X]";
    const std::string ICON_WARNING = "[!]";
    const std::string ICON_INFO = "[i]";
    const std::string ICON_TIP = "[*]";
    const std::string ICON_STAR = "[*]";
    const std::string ICON_SPARKLES = "[*]";
    const std::string ICON_USER = "[U]";
    const std::string ICON_USERS = "[UU]";
    const std::string ICON_KEY = "[K]";
    const std::string ICON_BOX = "[B]";
    const std::string ICON_CART = "[$]";
    const std::string ICON_MONEY = "[$]";
    const std::string ICON_CHART = "[#]";
    const std::string ICON_ROBOT = "[AI]";
    const std::string ICON_SEARCH = "[?]";
    const std::string ICON_SETTINGS = "[S]";
    const std::string ICON_CLIPBOARD = "[C]";
    const std::string ICON_PACKAGE = "[P]";
    const std::string ICON_TAG = "[T]";
    
    // Standard Widths
    const int STANDARD_WIDTH = 80;
    const int WIDE_WIDTH = 120;
    const int MENU_WIDTH = 60;
    const int CONSOLE_WIDTH = 120;  // For centering calculations
    
    /**
     * Enable ANSI color support on Windows console
     */
    void enableColors();
    
    /**
     * Print centered line
     */
    void printCentered(const std::string& text, const std::string& color = COLOR_RESET);
    
    /**
     * Get left padding for centering
     */
    std::string getLeftPadding(int contentWidth);
    
    /**
     * Print a fancy header box (centered and colored)
     */
    void printHeader(const std::string& title, int width = STANDARD_WIDTH);
    
    /**
     * Print header that matches table width (Design Option 3 - Bold Professional)
     * Automatically calculates width from table column widths
     */
    void printHeaderForTable(const std::string& title, const std::vector<int>& tableWidths);
    
    /**
     * Print a section header
     */
    void printSectionHeader(const std::string& title, const std::string& icon = "");
    
    /**
     * Print section title (alias for compatibility)
     */
    void printSectionTitle(const std::string& title);
    
    /**
     * Print a simple separator line
     */
    void printLine(char character = '=', int length = STANDARD_WIDTH);
    
    /**
     * Print a double-line separator
     */
    void printDoubleLine(int length = STANDARD_WIDTH);
    
    /**
     * Print a menu box
     */
    void printMenuBox(const std::string& title, const std::vector<std::string>& options);
    
    /**
     * Print a success message
     */
    void printSuccess(const std::string& message);
    
    /**
     * Print an error message
     */
    void printError(const std::string& message);
    
    /**
     * Print a warning message
     */
    void printWarning(const std::string& message);
    
    /**
     * Print an info message
     */
    void printInfo(const std::string& message);
    
    /**
     * Print a tip message
     */
    void printTip(const std::string& message);
    
    /**
     * Print a boxed message
     */
    void printBox(const std::string& title, const std::vector<std::string>& content, int width = MENU_WIDTH);
    
    /**
     * Print table with modern styling
     */
    void printTable(const std::vector<std::string>& headers, 
                   const std::vector<std::vector<std::string>>& rows,
                   const std::vector<int>& widths);
    
    /**
     * Center text in a given width
     */
    std::string centerText(const std::string& text, int width);
    
    /**
     * Pad text to the right
     */
    std::string padRight(const std::string& text, int width);
    
    /**
     * Pad text to the left
     */
    std::string padLeft(const std::string& text, int width);
}

#endif // UTILS_H
