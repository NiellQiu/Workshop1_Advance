#include "../include/Utils.h"
#include <iostream>
#include <algorithm>
#include <cctype>
#include <ctime>
#include <iomanip>
#include <sstream>
#include <regex>
#include <limits>
#include <random>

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
        if (val < std::numeric_limits<int>::min() || 
            val > std::numeric_limits<int>::max()) {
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
        std::tm* ltm = std::localtime(&now);
        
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
        std::tm* ltm = std::localtime(&now);
        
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
    std::cout << "\nPress Enter to continue...";
    std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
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
        std::uniform_int_distribution<> distribution(0, chars.size() - 1);
        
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
        std::cerr << "Error: Headers and widths size mismatch" << std::endl;
        return;
    }
    
    try {
        printSeparator(widths);
        std::cout << "|";
        for (size_t i = 0; i < headers.size(); ++i) {
            std::cout << " " << std::left << std::setw(widths[i]) << headers[i] << " |";
        }
        std::cout << std::endl;
        printSeparator(widths);
    } catch (...) {
        std::cerr << "Error printing table header" << std::endl;
    }
}

void printTableRow(const std::vector<std::string>& values, 
                  const std::vector<int>& widths) {
    if (values.size() != widths.size()) {
        std::cerr << "Error: Values and widths size mismatch" << std::endl;
        return;
    }
    
    try {
        std::cout << "|";
        for (size_t i = 0; i < values.size(); ++i) {
            std::string val = values[i];
            if (val.length() > static_cast<size_t>(widths[i])) {
                val = val.substr(0, widths[i] - 3) + "...";
            }
            std::cout << " " << std::left << std::setw(widths[i]) << val << " |";
        }
        std::cout << std::endl;
    } catch (...) {
        std::cerr << "Error printing table row" << std::endl;
    }
}

void printSeparator(const std::vector<int>& widths) {
    try {
        std::cout << "+";
        for (int width : widths) {
            std::cout << std::string(width + 2, '-') << "+";
        }
        std::cout << std::endl;
    } catch (...) {
        std::cerr << "Error printing separator" << std::endl;
    }
}

} // namespace Utils
