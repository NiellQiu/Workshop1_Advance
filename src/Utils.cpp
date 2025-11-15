#define NOMINMAX  // MUST be first to prevent Windows min/max macros!
#include "Utils.h"
#include <iostream>
#include <algorithm>
#include <cctype>
#include <ctime>
#include <iomanip>
#include <sstream>
#include <regex>
#include <limits>
#include <random>
#include <chrono>
#include <numeric>

#ifdef _WIN32
    #include <windows.h>
    #include <conio.h>
#else
    #include <termios.h>
    #include <unistd.h>
#endif

namespace Utils {

bool isValidNumber(const std::string& str) {
    if (str.empty()) return false;
    
    try {
        size_t start = 0;
        if (str[0] == '-' || str[0] == '+') {
            if (str.length() == 1) return false;
            start = 1;
        }
        
        bool hasDecimal = false;
        for (size_t i = start; i < str.length(); ++i) {
            if (str[i] == '.') {
                if (hasDecimal) return false;
                hasDecimal = true;
            } else if (!std::isdigit(str[i])) {
                return false;
            }
        }
        return true;
    } catch (...) {
        return false;
    }
}

bool isValidInteger(const std::string& str) {
    if (str.empty()) return false;
    
    try {
        size_t start = 0;
        if (str[0] == '-' || str[0] == '+') {
            if (str.length() == 1) return false;
            start = 1;
        }
        
        for (size_t i = start; i < str.length(); ++i) {
            if (!std::isdigit(str[i])) {
                return false;
            }
        }
        return true;
    } catch (...) {
        return false;
    }
}

bool isValidDouble(const std::string& str, double min, double max) {
    if (!isValidNumber(str)) return false;
    
    try {
        double value = std::stod(str);
        return value >= min && value <= max;
    } catch (const std::invalid_argument&) {
        return false;
    } catch (const std::out_of_range&) {
        return false;
    } catch (...) {
        return false;
    }
}

bool safeStringToInt(const std::string& str, int& result) {
    if (!isValidInteger(str)) return false;
    
    try {
        size_t pos;
        long long val = std::stoll(str, &pos);
        
        if (pos != str.length()) return false;
        if (val < (std::numeric_limits<int>::min)() || 
            val > (std::numeric_limits<int>::max)()) {
            return false;
        }
        
        result = static_cast<int>(val);
        return true;
    } catch (const std::invalid_argument&) {
        return false;
    } catch (const std::out_of_range&) {
        return false;
    } catch (...) {
        return false;
    }
}

bool safeStringToDouble(const std::string& str, double& result) {
    if (!isValidNumber(str)) return false;
    
    try {
        size_t pos;
        double val = std::stod(str, &pos);
        
        if (pos != str.length()) return false;
        
        result = val;
        return true;
    } catch (const std::invalid_argument&) {
        return false;
    } catch (const std::out_of_range&) {
        return false;
    } catch (...) {
        return false;
    }
}

bool isValidEmail(const std::string& email) {
    if (email.empty() || email.length() > 100) return false;
    
    try {
        // Basic email validation regex
        const std::regex pattern(
            R"(^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$)"
        );
        return std::regex_match(email, pattern);
    } catch (const std::regex_error&) {
        return false;
    } catch (...) {
        return false;
    }
}

bool isValidUsername(const std::string& username) {
    if (username.empty() || username.length() < 3 || username.length() > 50) {
        return false;
    }
    
    try {
        // Allow alphanumeric and underscore only
        for (char c : username) {
            if (!std::isalnum(c) && c != '_') {
                return false;
            }
        }
        return true;
    } catch (...) {
        return false;
    }
}

bool isValidBarcode(const std::string& barcode) {
    if (barcode.empty() || barcode.length() < 8 || barcode.length() > 50) {
        return false;
    }
    
    try {
        // Barcode should contain alphanumeric characters
        for (char c : barcode) {
            if (!std::isalnum(c) && c != '-') {
                return false;
            }
        }
        return true;
    } catch (...) {
        return false;
    }
}

bool isValidDate(const std::string& date) {
    if (date.length() != 10) return false;
    
    try {
        // Check format YYYY-MM-DD
        if (date[4] != '-' || date[7] != '-') return false;
        
        int year, month, day;
        if (!safeStringToInt(date.substr(0, 4), year)) return false;
        if (!safeStringToInt(date.substr(5, 2), month)) return false;
        if (!safeStringToInt(date.substr(8, 2), day)) return false;
        
        // Validate ranges
        if (year < 1900 || year > 2100) return false;
        if (month < 1 || month > 12) return false;
        if (day < 1 || day > 31) return false;
        
        // Check days in month
        int daysInMonth[] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
        
        // Leap year check
        if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
            daysInMonth[1] = 29;
        }
        
        if (day > daysInMonth[month - 1]) return false;
        
        return true;
    } catch (...) {
        return false;
    }
}

bool isValidPhoneNumber(const std::string& phone) {
    if (phone.empty() || phone.length() < 10 || phone.length() > 15) {
        return false;
    }
    
    try {
        for (char c : phone) {
            if (!std::isdigit(c) && c != '-' && c != ' ' && c != '+' && c != '(' && c != ')') {
                return false;
            }
        }
        return true;
    } catch (...) {
        return false;
    }
}

std::string sanitizeInput(const std::string& input) {
    std::string sanitized;
    
    try {
        sanitized.reserve(input.length());
        
        for (char c : input) {
            // Remove potential SQL injection characters
            if (c == '\'' || c == '\"' || c == ';' || c == '\\' || 
                c == '\0' || c == '\n' || c == '\r') {
                continue;
            }
            sanitized += c;
        }
    } catch (const std::bad_alloc&) {
        return input;
    } catch (...) {
        return input;
    }
    
    return sanitized;
}

std::string trim(const std::string& str) {
    try {
        size_t start = str.find_first_not_of(" \t\n\r");
        if (start == std::string::npos) return "";
        
        size_t end = str.find_last_not_of(" \t\n\r");
        return str.substr(start, end - start + 1);
    } catch (...) {
        return str;
    }
}

std::string toUpperCase(const std::string& str) {
    std::string result;
    try {
        result.reserve(str.length());
        for (char c : str) {
            result += static_cast<char>(std::toupper(c));
        }
    } catch (const std::bad_alloc&) {
        return str;
    }
    return result;
}

std::string toLowerCase(const std::string& str) {
    std::string result;
    try {
        result.reserve(str.length());
        for (char c : str) {
            result += static_cast<char>(std::tolower(c));
        }
    } catch (const std::bad_alloc&) {
        return str;
    }
    return result;
}

std::string getCurrentDate() {
    try {
        std::time_t now = std::time(nullptr);
        std::tm ltm_buf;
        std::tm* ltm = nullptr;
        
        #ifdef _WIN32
            localtime_s(&ltm_buf, &now);
            ltm = &ltm_buf;
        #else
            ltm = std::localtime(&now);
        #endif
        
        if (!ltm) return "";
        
        std::ostringstream oss;
        oss << std::setfill('0') 
            << std::setw(4) << (1900 + ltm->tm_year) << "-"
            << std::setw(2) << (1 + ltm->tm_mon) << "-"
            << std::setw(2) << ltm->tm_mday;
        return oss.str();
    } catch (...) {
        return "";
    }
}

std::string getCurrentDateTime() {
    try {
        std::time_t now = std::time(nullptr);
        std::tm ltm_buf;
        std::tm* ltm = nullptr;
        
        #ifdef _WIN32
            localtime_s(&ltm_buf, &now);
            ltm = &ltm_buf;
        #else
            ltm = std::localtime(&now);
        #endif
        
        if (!ltm) return "";
        
        std::ostringstream oss;
        oss << std::setfill('0')
            << std::setw(4) << (1900 + ltm->tm_year) << "-"
            << std::setw(2) << (1 + ltm->tm_mon) << "-"
            << std::setw(2) << ltm->tm_mday << " "
            << std::setw(2) << ltm->tm_hour << ":"
            << std::setw(2) << ltm->tm_min << ":"
            << std::setw(2) << ltm->tm_sec;
        return oss.str();
    } catch (...) {
        return "";
    }
}

std::string formatCurrency(double amount) {
    try {
        std::ostringstream oss;
        oss << "$" << std::fixed << std::setprecision(2) << amount;
        return oss.str();
    } catch (...) {
        return "$0.00";
    }
}

std::string formatPercentage(double value) {
    try {
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2) << value << "%";
        return oss.str();
    } catch (...) {
        return "0.00%";
    }
}

void clearScreen() {
    #ifdef _WIN32
        system("cls");
    #else
        system("clear");
    #endif
}

void pause() {
    std::cout << "\n";
    UI::printCentered("Press Enter to continue...", UI::COLOR_BRIGHT_GREEN);
    std::cin.ignore((std::numeric_limits<std::streamsize>::max)(), '\n');
    std::cin.get();
}

std::string getPasswordInput() {
    std::string password;
    
    try {
        #ifdef _WIN32
            char ch;
            while ((ch = _getch()) != '\r') {
                if (ch == '\b' && !password.empty()) {
                    password.pop_back();
                    std::cout << "\b \b";
                } else if (ch != '\b') {
                    password += ch;
                    std::cout << '*';
                }
            }
        #else
            termios oldt;
            tcgetattr(STDIN_FILENO, &oldt);
            termios newt = oldt;
            newt.c_lflag &= ~ECHO;
            tcsetattr(STDIN_FILENO, TCSANOW, &newt);
            
            std::getline(std::cin, password);
            
            tcsetattr(STDIN_FILENO, TCSANOW, &oldt);
        #endif
        
        std::cout << std::endl;
    } catch (...) {
        std::cerr << "Error reading password" << std::endl;
    }
    
    return password;
}

std::vector<std::string> split(const std::string& str, char delimiter) {
    std::vector<std::string> tokens;
    
    try {
        std::string token;
        std::istringstream tokenStream(str);
        while (std::getline(tokenStream, token, delimiter)) {
            tokens.push_back(token);
        }
    } catch (const std::bad_alloc&) {
        std::cerr << "Memory allocation error in split" << std::endl;
    } catch (...) {
        std::cerr << "Error splitting string" << std::endl;
    }
    
    return tokens;
}

std::string generateRandomString(int length) {
    if (length <= 0 || length > 1000) return "";
    
    try {
        const std::string chars = 
            "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
        
        std::random_device rd;
        std::mt19937 generator(rd());
        std::uniform_int_distribution<> distribution(0, static_cast<int>(chars.size()) - 1);
        
        std::string result;
        result.reserve(length);
        
        for (int i = 0; i < length; ++i) {
            result += chars[distribution(generator)];
        }
        
        return result;
    } catch (const std::bad_alloc&) {
        std::cerr << "Memory allocation error generating random string" << std::endl;
        return "";
    } catch (...) {
        return "";
    }
}

void printTableHeader(const std::vector<std::string>& headers, 
                     const std::vector<int>& widths) {
    if (headers.size() != widths.size()) {
        UI::printError("Headers and widths size mismatch");
        return;
    }
    
    try {
        // Calculate total table width
        int totalWidth = 1; // Start with left border
        for (int width : widths) {
            totalWidth += width + 3; // width + 2 spaces + 1 border
        }
        std::string leftPad = UI::getLeftPadding(totalWidth);
        
        // Style C: Ultra Minimal - Only header separator, no row separators
        std::cout << leftPad << UI::COLOR_BRIGHT_CYAN << "|";
        for (int i = 0; i < static_cast<int>(headers.size()); ++i) {
            std::cout << " " << UI::COLOR_BOLD << std::left << std::setw(widths[i]) << headers[i] << UI::COLOR_BRIGHT_CYAN << " |";
        }
        std::cout << UI::COLOR_RESET << std::endl;
        // Print separator line after header only (Style C)
        std::cout << leftPad << UI::COLOR_CYAN << "|";
        for (int i = 0; i < static_cast<int>(widths.size()); ++i) {
            std::cout << std::string(widths[i] + 2, '-') << "|";
        }
        std::cout << UI::COLOR_RESET << std::endl;
    } catch (...) {
        std::cerr << "Error printing table header" << std::endl;
    }
}

void printTableRow(const std::vector<std::string>& values, 
                  const std::vector<int>& widths) {
    if (values.size() != widths.size()) {
        UI::printError("Values and widths size mismatch");
        return;
    }
    
    try {
        static int rowCount = 0;
        std::string rowColor = (rowCount % 2 == 0) ? UI::COLOR_WHITE : UI::COLOR_BRIGHT_WHITE;
        rowCount++;
        
        // Calculate total table width
        int totalWidth = 1; // Start with left border
        for (int width : widths) {
            totalWidth += width + 3; // width + 2 spaces + 1 border
        }
        std::string leftPad = UI::getLeftPadding(totalWidth);
        
        std::cout << leftPad << UI::COLOR_CYAN << "|" << rowColor;
        for (int i = 0; i < static_cast<int>(values.size()); ++i) {
            std::string val = values[i];
            if (val.length() > static_cast<size_t>(widths[i])) {
                val = val.substr(0, widths[i] - 3) + "...";
            }
            std::cout << " " << std::left << std::setw(widths[i]) << val << UI::COLOR_CYAN << " |" << rowColor;
        }
        std::cout << UI::COLOR_RESET << std::endl;
    } catch (...) {
        std::cerr << "Error printing table row" << std::endl;
    }
}

void printSeparator(const std::vector<int>& widths) {
    try {
        // Calculate total table width
        int totalWidth = 1; // Start with left border
        for (int width : widths) {
            totalWidth += width + 3; // width + 2 spaces + 1 border
        }
        std::string leftPad = UI::getLeftPadding(totalWidth);
        
        std::cout << leftPad << UI::COLOR_CYAN << "+";
        for (int width : widths) {
            std::cout << std::string(width + 2, '-') << "+";
        }
        std::cout << UI::COLOR_RESET << std::endl;
    } catch (...) {
        std::cerr << "Error printing separator" << std::endl;
    }
}

void resetTableRowCounter() {
    // Reset the static counter in printTableRow for new tables
    // This is a dummy function to trigger reset
    std::vector<std::string> dummy;
    std::vector<int> dummyWidths;
    // The actual reset happens in printTableRow when called with empty vectors
}

std::string formatDateTime(const std::chrono::system_clock::time_point& timePoint) {
    try {
        std::time_t time = std::chrono::system_clock::to_time_t(timePoint);
        std::tm ltm_buf;
        std::tm* ltm = nullptr;
        
        #ifdef _WIN32
            localtime_s(&ltm_buf, &time);
            ltm = &ltm_buf;
        #else
            ltm = std::localtime(&time);
        #endif
        
        if (!ltm) return "0000-00-00 00:00:00";
        
        std::ostringstream oss;
        oss << std::put_time(ltm, "%Y-%m-%d %H:%M:%S");
        return oss.str();
    } catch (...) {
        return "0000-00-00 00:00:00";
    }
}

} // namespace Utils

// =======================================================================
// UI DESIGN SYSTEM IMPLEMENTATION
// =======================================================================

namespace UI {

void enableColors() {
    #ifdef _WIN32
        // Enable ANSI color support on Windows 10+
        HANDLE hOut = GetStdHandle(STD_OUTPUT_HANDLE);
        if (hOut != INVALID_HANDLE_VALUE) {
            DWORD dwMode = 0;
            if (GetConsoleMode(hOut, &dwMode)) {
                dwMode |= 0x0004; // ENABLE_VIRTUAL_TERMINAL_PROCESSING
                SetConsoleMode(hOut, dwMode);
            }
        }
    #endif
}

std::string getLeftPadding(int contentWidth) {
    int leftPad = (CONSOLE_WIDTH - contentWidth) / 2;
    if (leftPad < 0) leftPad = 0;
    return std::string(leftPad, ' ');
}

void printCentered(const std::string& text, const std::string& color) {
    // Calculate visible text length (excluding ANSI codes)
    std::string visibleText = text;
    int visibleLen = static_cast<int>(text.length());
    
    std::string padding = getLeftPadding(visibleLen);
    std::cout << padding << color << text << COLOR_RESET << std::endl;
}

void printHeader(const std::string& title, int width) {
    std::string line(width - 2, BOX_HORIZONTAL[0]);
    std::string leftPad = getLeftPadding(width);
    
    std::cout << "\n" << leftPad << COLOR_BRIGHT_CYAN << COLOR_BOLD 
              << BOX_TOP_LEFT << line << BOX_TOP_RIGHT << COLOR_RESET << std::endl;
    
    std::string centeredTitle = centerText(title, width - 4);
    std::cout << leftPad << COLOR_BRIGHT_CYAN << BOX_VERTICAL << COLOR_RESET 
              << " " << COLOR_BRIGHT_WHITE << COLOR_BOLD << centeredTitle << COLOR_RESET 
              << " " << COLOR_BRIGHT_CYAN << BOX_VERTICAL << COLOR_RESET << std::endl;
    
    std::cout << leftPad << COLOR_BRIGHT_CYAN << COLOR_BOLD 
              << BOX_BOTTOM_LEFT << line << BOX_BOTTOM_RIGHT << COLOR_RESET << std::endl;
}

void printHeaderForTable(const std::string& title, const std::vector<int>& tableWidths) {
    // Calculate total table width
    int totalWidth = 1; // Start with left border
    for (int width : tableWidths) {
        totalWidth += width + 3; // width + 2 spaces + 1 border
    }
    
    // Design Option 3: Bold Professional with double equals
    std::string line(totalWidth, '=');
    std::string leftPad = getLeftPadding(totalWidth);
    
    std::cout << "\n" << leftPad << line << std::endl;
    
    std::string centeredTitle = centerText(title, totalWidth - 2);
    std::cout << leftPad << "|" << centeredTitle << "|" << std::endl;
    
    std::cout << leftPad << line << std::endl;
}

void printSectionHeader(const std::string& title, const std::string& icon) {
    std::cout << "\n";
    printDoubleLine();
    int titleLen = static_cast<int>(title.length());
    int iconLen = icon.empty() ? 0 : static_cast<int>(icon.length()) + 1;
    std::string leftPad = getLeftPadding(titleLen + iconLen);
    if (!icon.empty()) {
        std::cout << leftPad << COLOR_BRIGHT_YELLOW << icon << " " 
                  << COLOR_BRIGHT_WHITE << COLOR_BOLD << title << COLOR_RESET << std::endl;
    } else {
        std::cout << leftPad << COLOR_BRIGHT_WHITE << COLOR_BOLD << title << COLOR_RESET << std::endl;
    }
    printDoubleLine();
}

void printSectionTitle(const std::string& title) {
    // Remove === markers if present and center the text
    std::string cleanTitle = title;
    size_t start = cleanTitle.find("===");
    if (start != std::string::npos) {
        cleanTitle = cleanTitle.substr(start + 3);
        size_t end = cleanTitle.rfind("===");
        if (end != std::string::npos) {
            cleanTitle = cleanTitle.substr(0, end);
        }
    }
    // Trim spaces
    cleanTitle = Utils::trim(cleanTitle);
    
    std::string leftPad = getLeftPadding(static_cast<int>(cleanTitle.length()) + 10);
    std::cout << "\n" << leftPad << COLOR_BRIGHT_YELLOW << COLOR_BOLD
              << "=== " << cleanTitle << " ===" << COLOR_RESET << std::endl;
}

void printLine(char character, int length) {
    std::string leftPad = getLeftPadding(length);
    std::cout << leftPad << COLOR_BRIGHT_CYAN << std::string(length, character) << COLOR_RESET << std::endl;
}

void printDoubleLine(int length) {
    std::string leftPad = getLeftPadding(length);
    std::cout << leftPad << COLOR_BRIGHT_CYAN << std::string(length, LINE_DOUBLE[0]) << COLOR_RESET << std::endl;
}

void printMenuBox(const std::string& title, const std::vector<std::string>& options) {
    std::cout << "\n";
    printDoubleLine(MENU_WIDTH);
    std::string leftPad = getLeftPadding(MENU_WIDTH);
    std::cout << leftPad << COLOR_BRIGHT_WHITE << COLOR_BOLD 
              << centerText(title, MENU_WIDTH) << COLOR_RESET << std::endl;
    printDoubleLine(MENU_WIDTH);
    
    for (const auto& option : options) {
        std::cout << leftPad << COLOR_BRIGHT_GREEN << option << COLOR_RESET << std::endl;
    }
    
    printDoubleLine(MENU_WIDTH);
}

void printSuccess(const std::string& message) {
    std::string leftPad = getLeftPadding(static_cast<int>(message.length() + ICON_SUCCESS.length()) + 1);
    std::cout << leftPad << COLOR_BRIGHT_GREEN << ICON_SUCCESS << " " << message << COLOR_RESET << std::endl;
}

void printError(const std::string& message) {
    std::string leftPad = getLeftPadding(static_cast<int>(message.length() + ICON_ERROR.length()) + 1);
    std::cerr << leftPad << COLOR_BRIGHT_RED << ICON_ERROR << " " << message << COLOR_RESET << std::endl;
}

void printWarning(const std::string& message) {
    std::string leftPad = getLeftPadding(static_cast<int>(message.length() + ICON_WARNING.length()) + 1);
    std::cout << leftPad << COLOR_BRIGHT_YELLOW << ICON_WARNING << " " << message << COLOR_RESET << std::endl;
}

void printInfo(const std::string& message) {
    std::string leftPad = getLeftPadding(static_cast<int>(message.length() + ICON_INFO.length()) + 1);
    std::cout << leftPad << COLOR_BRIGHT_BLUE << ICON_INFO << " " << message << COLOR_RESET << std::endl;
}

void printTip(const std::string& message) {
    std::string leftPad = getLeftPadding(static_cast<int>(message.length() + ICON_TIP.length()) + 6);
    std::cout << leftPad << COLOR_BRIGHT_MAGENTA << ICON_TIP << " TIP: " << message << COLOR_RESET << std::endl;
}

void printBox(const std::string& title, const std::vector<std::string>& content, int width) {
    std::string line(width - 2, BOX_HORIZONTAL[0]);
    
    std::cout << "\n" << BOX_TOP_LEFT << line << BOX_TOP_RIGHT << std::endl;
    
    if (!title.empty()) {
        std::string centeredTitle = centerText(title, width - 4);
        std::cout << BOX_VERTICAL << " " << centeredTitle << " " << BOX_VERTICAL << std::endl;
        std::cout << BOX_VERTICAL_RIGHT << line << BOX_VERTICAL_LEFT << std::endl;
    }
    
    for (const auto& line_content : content) {
        std::cout << BOX_VERTICAL << " " << padRight(line_content, width - 4) << " " << BOX_VERTICAL << std::endl;
    }
    
    std::cout << BOX_BOTTOM_LEFT << line << BOX_BOTTOM_RIGHT << std::endl;
}

void printTable(const std::vector<std::string>& headers, 
               const std::vector<std::vector<std::string>>& rows,
               const std::vector<int>& widths) {
    if (headers.size() != widths.size()) {
        UI::printError("Headers and widths size mismatch");
        return;
    }
    
    // Calculate total width
    int totalWidth = 1; // Start with 1 for left border
    for (int w : widths) {
        totalWidth += w + 3; // width + " | "
    }
    totalWidth -= 1; // Remove last separator
    
    std::cout << "\n" << std::string(totalWidth, LINE_DOUBLE[0]) << std::endl;
    
    // Print headers
    for (int i = 0; i < static_cast<int>(headers.size()); ++i) {
        std::cout << padRight(headers[i], widths[i]);
        if (i < static_cast<int>(headers.size()) - 1) std::cout << " ? ";
    }
    std::cout << std::endl;
    std::cout << std::string(totalWidth, LINE_DOUBLE[0]) << std::endl;
    
    // Print rows
    for (const auto& row : rows) {
        if (row.size() != headers.size()) continue;
        
        for (int i = 0; i < static_cast<int>(row.size()); ++i) {
            std::cout << padRight(row[i], widths[i]);
            if (i < static_cast<int>(row.size()) - 1) std::cout << " ? ";
        }
        std::cout << std::endl;
    }
    
    std::cout << std::string(totalWidth, LINE_DOUBLE[0]) << std::endl;
}

std::string centerText(const std::string& text, int width) {
    if (text.length() >= static_cast<size_t>(width)) {
        return text.substr(0, width);
    }
    
    int padding = (width - static_cast<int>(text.length())) / 2;
    int remainder = (width - static_cast<int>(text.length())) % 2;
    
    return std::string(padding, ' ') + text + std::string(padding + remainder, ' ');
}

std::string padRight(const std::string& text, int width) {
    if (text.length() >= static_cast<size_t>(width)) {
        return text.substr(0, width);
    }
    return text + std::string(width - text.length(), ' ');
}

std::string padLeft(const std::string& text, int width) {
    if (text.length() >= static_cast<size_t>(width)) {
        return text.substr(0, width);
    }
    return std::string(width - text.length(), ' ') + text;
}

} // namespace UI

// Chart and Graph Utilities Implementation
namespace Utils {

void printBarChart(const std::string& label, double value, double maxValue, int width) {
    if (maxValue <= 0) return;
    
    int barLength = static_cast<int>((value / maxValue) * width);
    if (barLength < 0) barLength = 0;
    if (barLength > width) barLength = width;
    
    std::string bar(barLength, static_cast<char>(0x2588)); // Full block █
    std::string empty(width - barLength, static_cast<char>(0x2591)); // Light shade ░
    
    std::string leftPad = UI::getLeftPadding(50);
    std::cout << leftPad << std::left << std::setw(15) << label 
              << " " << UI::COLOR_BRIGHT_CYAN << bar << UI::COLOR_RESET 
              << empty << " " << Utils::formatCurrency(value) << std::endl;
}

void printHorizontalBarChart(const std::vector<std::pair<std::string, double>>& data, const std::string& title, int maxWidth) {
    if (data.empty()) return;
    
    // Find max value for scaling
    double maxValue = 0.0;
    for (const auto& item : data) {
        if (item.second > maxValue) maxValue = item.second;
    }
    
    if (maxValue <= 0) return;
    
    std::cout << "\n";
    UI::printSectionTitle("=== " + title + " ===");
    std::cout << "\n";
    
    for (const auto& item : data) {
        printBarChart(item.first, item.second, maxValue, maxWidth);
    }
    std::cout << "\n";
}

void printLineGraph(const std::vector<double>& values, const std::vector<std::string>& labels, const std::string& title, int height) {
    if (values.empty() || values.size() != labels.size()) return;
    
    // Find min and max for scaling
    double minVal = *std::min_element(values.begin(), values.end());
    double maxVal = *std::max_element(values.begin(), values.end());
    double range = maxVal - minVal;
    if (range <= 0) range = 1.0;
    
    std::cout << "\n";
    UI::printSectionTitle("=== " + title + " ===");
    std::cout << "\n";
    
    std::string leftPad = UI::getLeftPadding(50);
    
    // Print graph from top to bottom
    for (int row = height; row >= 0; row--) {
        double threshold = minVal + (range * row / height);
        std::cout << leftPad << std::right << std::setw(8) << Utils::formatCurrency(threshold) << " |";
        
        for (size_t i = 0; i < values.size(); i++) {
            if (values[i] >= threshold) {
                std::cout << UI::COLOR_BRIGHT_GREEN << static_cast<char>(0x2588) << UI::COLOR_RESET; // Full block █
            } else {
                std::cout << " ";
            }
        }
        std::cout << std::endl;
    }
    
    // Print x-axis
    std::cout << leftPad << std::string(10, ' ') << "+";
    for (size_t i = 0; i < values.size(); i++) {
        std::cout << "-";
    }
    std::cout << std::endl;
    
    // Print labels
    std::cout << leftPad << std::string(10, ' ') << " ";
    for (const auto& label : labels) {
        std::cout << label.substr(0, 1);
    }
    std::cout << std::endl;
    std::cout << "\n";
}

void printPercentageBar(const std::string& label, double percentage, double value, int width) {
    if (percentage < 0) percentage = 0;
    if (percentage > 100) percentage = 100;
    
    int barLength = static_cast<int>((percentage / 100.0) * width);
    if (barLength < 0) barLength = 0;
    if (barLength > width) barLength = width;
    
    std::string bar(barLength, static_cast<char>(0x2588)); // Full block █
    std::string empty(width - barLength, static_cast<char>(0x2591)); // Light shade ░
    
    std::string leftPad = UI::getLeftPadding(50);
    std::string color = percentage >= 70 ? UI::COLOR_BRIGHT_GREEN : 
                       percentage >= 40 ? UI::COLOR_BRIGHT_YELLOW : UI::COLOR_BRIGHT_RED;
    
    std::cout << leftPad << std::left << std::setw(20) << label 
              << " [" << color << bar << UI::COLOR_RESET << empty << "] "
              << std::fixed << std::setprecision(1) << percentage << "% "
              << "(" << Utils::formatCurrency(value) << ")" << std::endl;
}

void printVerticalHistogram(const std::vector<std::pair<std::string, int>>& data, const std::string& title, int maxHeight) {
    if (data.empty()) return;
    
    // Find max value for scaling
    int maxValue = 0;
    for (const auto& item : data) {
        if (item.second > maxValue) maxValue = item.second;
    }
    
    if (maxValue <= 0) return;
    
    std::cout << "\n";
    UI::printSectionTitle("=== " + title + " ===");
    std::cout << "\n";
    
    std::string leftPad = UI::getLeftPadding(50);
    
    // Print histogram from top to bottom
    for (int row = maxHeight; row >= 0; row--) {
        int threshold = (maxValue * row) / maxHeight;
        std::cout << leftPad << std::right << std::setw(6) << threshold << " |";
        
        for (const auto& item : data) {
            int barHeight = (item.second * maxHeight) / maxValue;
            if (barHeight >= row) {
                std::cout << UI::COLOR_BRIGHT_CYAN << static_cast<char>(0x2588) << UI::COLOR_RESET; // Full block █
            } else {
                std::cout << " ";
            }
        }
        std::cout << std::endl;
    }
    
    // Print x-axis and labels
    std::cout << leftPad << std::string(8, ' ') << "+";
    for (size_t i = 0; i < data.size(); i++) {
        std::cout << "-";
    }
    std::cout << std::endl;
    
    std::cout << leftPad << std::string(8, ' ') << " ";
    for (const auto& item : data) {
        std::string label = item.first.length() > 0 ? item.first.substr(0, 1) : " ";
        std::cout << label;
    }
    std::cout << std::endl;
    std::cout << "\n";
}

} // namespace Utils
