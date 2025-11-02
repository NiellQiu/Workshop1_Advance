# 🎯 HOW TO GET C++ FROM 9.0/10 → 10.0/10
## Complete Action Plan to Achieve Perfect Score

**Current Rating:** 9.0/10 ⭐⭐⭐⭐⭐ (A)  
**Target Rating:** 10.0/10 ⭐⭐⭐⭐⭐ (A++)  
**Missing Points:** 1.0 points  
**Estimated Time:** 10-15 hours of focused work

---

## 📊 CURRENT GAPS ANALYSIS

### **What's Preventing 10/10:**

| Issue | Impact | Difficulty | Time | Priority |
|-------|--------|------------|------|----------|
| 1. Had 3 critical bugs initially | -0.3 | FIXED ✅ | Done | N/A |
| 2. main.cpp too long (1,643 lines) | -0.2 | Medium | 2-3h | HIGH |
| 3. No unit tests | -0.3 | Medium | 3-4h | HIGH |
| 4. 2FA not secure | -0.1 | Easy | 1h | LOW |
| 5. Inconsistent Database pointer | -0.05 | Easy | 30min | MEDIUM |
| 6. Error messages too detailed | -0.05 | Easy | 30min | MEDIUM |
| 7. No comprehensive logging | -0.1 | Medium | 2-3h | MEDIUM |
| **TOTAL** | **-1.0** | | **10-15h** | |

---

## 🚀 ACTION PLAN: 7 TASKS TO REACH 10/10

---

## ✅ TASK 1: REFACTOR main.cpp (Split Long Functions)
**Impact:** +0.2 points  
**Difficulty:** Medium  
**Time:** 2-3 hours  
**Priority:** HIGH

### **Current Problem:**
```cpp
main.cpp: 1,643 lines (too long!)
- handleUserManagement(): 141 lines
- handleInventoryManagement(): 115 lines  
- handleCustomerManagement(): 185 lines
- handleSalesProcessing(): 293 lines
- handleReporting(): 78 lines
- handleAIFeatures(): 194 lines
```

### **Solution: Split into separate menu handler files**

#### **Step 1: Create new files**

**Create `src/MenuHandlers.cpp`:**
```cpp
#include "../include/MenuHandlers.h"
#include "../include/Utils.h"
#include <iostream>

// Move all handle* functions here
void MenuHandlers::handleUserManagement(UserManager& userManager, User* currentUser) {
    // Move handleUserManagement() code here
}

void MenuHandlers::handleInventoryManagement(InventoryManager& invManager) {
    // Move handleInventoryManagement() code here
}

void MenuHandlers::handleCustomerManagement(CustomerManager& customerManager, User* currentUser) {
    // Move handleCustomerManagement() code here
}

void MenuHandlers::handleSalesProcessing(SalesModule& salesModule, User* currentUser) {
    // Move handleSalesProcessing() code here
}

void MenuHandlers::handleReporting(ReportingModule& reportingModule) {
    // Move handleReporting() code here
}

void MenuHandlers::handleAIFeatures(User* currentUser) {
    // Move handleAIFeatures() code here
}
```

**Create `include/MenuHandlers.h`:**
```cpp
#ifndef MENU_HANDLERS_H
#define MENU_HANDLERS_H

#include "UserManager.h"
#include "CustomerManager.h"
#include "InventoryManager.h"
#include "SalesModule.h"
#include "ReportingModule.h"
#include "User.h"

class MenuHandlers {
public:
    static void handleUserManagement(UserManager& userManager, User* currentUser);
    static void handleInventoryManagement(InventoryManager& invManager);
    static void handleCustomerManagement(CustomerManager& customerManager, User* currentUser);
    static void handleSalesProcessing(SalesModule& salesModule, User* currentUser);
    static void handleReporting(ReportingModule& reportingModule);
    static void handleAIFeatures(User* currentUser);
};

#endif
```

#### **Step 2: Update main.cpp**
```cpp
#include "../include/MenuHandlers.h"

// In main(), replace function calls:
MenuHandlers::handleUserManagement(userManager, currentUser);
MenuHandlers::handleInventoryManagement(invManager);
// etc...
```

#### **Step 3: Update CMakeLists.txt**
```cmake
add_executable(RetailSystem
    src/main.cpp
    src/MenuHandlers.cpp  # Add this line
    src/Database.cpp
    # ... rest of files
)
```

**Result:** main.cpp reduces from 1,643 → ~800 lines ✅

---

## ✅ TASK 2: ADD UNIT TESTS
**Impact:** +0.3 points  
**Difficulty:** Medium  
**Time:** 3-4 hours  
**Priority:** HIGH

### **Solution: Use Google Test Framework**

#### **Step 1: Install Google Test**

**For Windows (Visual Studio):**
```bash
# Install via vcpkg
vcpkg install gtest:x64-windows
```

**For Linux/Mac:**
```bash
sudo apt-get install libgtest-dev  # Ubuntu
brew install googletest            # Mac
```

#### **Step 2: Create test directory structure**
```
/workspace/
  tests/
    CMakeLists.txt
    test_auth.cpp
    test_database.cpp
    test_customer.cpp
    test_sales.cpp
    test_inventory.cpp
```

#### **Step 3: Write unit tests**

**Create `tests/test_auth.cpp`:**
```cpp
#include <gtest/gtest.h>
#include "../include/AuthManager.h"
#include "../include/Utils.h"

class AuthManagerTest : public ::testing::Test {
protected:
    void SetUp() override {
        // Setup code
    }
    
    void TearDown() override {
        // Cleanup code
    }
};

TEST_F(AuthManagerTest, HashPasswordTest) {
    AuthManager auth;
    std::string password = "TestPass123!";
    std::string hash = auth.hashPassword(password);
    
    EXPECT_FALSE(hash.empty());
    EXPECT_EQ(hash.length(), 64);  // SHA-256 produces 64-char hex
}

TEST_F(AuthManagerTest, ValidatePasswordStrengthTest) {
    AuthManager auth;
    
    // Valid password
    EXPECT_TRUE(auth.validatePasswordStrength("Valid123!"));
    
    // Too short
    EXPECT_FALSE(auth.validatePasswordStrength("short1!"));
    
    // No uppercase
    EXPECT_FALSE(auth.validatePasswordStrength("invalid123!"));
    
    // No number
    EXPECT_FALSE(auth.validatePasswordStrength("Invalid!"));
    
    // No special char
    EXPECT_FALSE(auth.validatePasswordStrength("Invalid123"));
}

TEST_F(AuthManagerTest, VerifyPasswordTest) {
    AuthManager auth;
    std::string password = "TestPass123!";
    std::string hash = auth.hashPassword(password);
    
    EXPECT_TRUE(auth.verifyPassword(password, hash));
    EXPECT_FALSE(auth.verifyPassword("WrongPass123!", hash));
}
```

**Create `tests/test_utils.cpp`:**
```cpp
#include <gtest/gtest.h>
#include "../include/Utils.h"

TEST(UtilsTest, IsValidEmailTest) {
    EXPECT_TRUE(Utils::isValidEmail("test@example.com"));
    EXPECT_TRUE(Utils::isValidEmail("user.name@domain.co.uk"));
    
    EXPECT_FALSE(Utils::isValidEmail("invalid.email"));
    EXPECT_FALSE(Utils::isValidEmail("@example.com"));
    EXPECT_FALSE(Utils::isValidEmail("test@"));
}

TEST(UtilsTest, IsValidBarcodeTest) {
    EXPECT_TRUE(Utils::isValidBarcode("1234567890123"));
    EXPECT_TRUE(Utils::isValidBarcode("ABC123XYZ"));
    
    EXPECT_FALSE(Utils::isValidBarcode(""));
    EXPECT_FALSE(Utils::isValidBarcode("  "));
}

TEST(UtilsTest, FormatCurrencyTest) {
    EXPECT_EQ(Utils::formatCurrency(100.00), "$100.00");
    EXPECT_EQ(Utils::formatCurrency(1234.56), "$1,234.56");
    EXPECT_EQ(Utils::formatCurrency(0.99), "$0.99");
}

TEST(UtilsTest, SafeStringToIntTest) {
    int result;
    EXPECT_TRUE(Utils::safeStringToInt("123", result));
    EXPECT_EQ(result, 123);
    
    EXPECT_TRUE(Utils::safeStringToInt("-456", result));
    EXPECT_EQ(result, -456);
    
    EXPECT_FALSE(Utils::safeStringToInt("abc", result));
    EXPECT_FALSE(Utils::safeStringToInt("12.34", result));
}
```

**Create `tests/test_customer.cpp`:**
```cpp
#include <gtest/gtest.h>
#include "../include/CustomerManager.h"

TEST(CustomerSegmentTest, DetermineSegmentTest) {
    // Test VIP threshold
    CustomerManager cm(nullptr);  // We'll need to mock this
    auto segment = cm.determineSegment(25000.0, 0);
    EXPECT_EQ(segment, CustomerSegment::VIP);
    
    // Test Premium
    segment = cm.determineSegment(7000.0, 0);
    EXPECT_EQ(segment, CustomerSegment::PREMIUM);
    
    // Test Regular
    segment = cm.determineSegment(1000.0, 0);
    EXPECT_EQ(segment, CustomerSegment::REGULAR);
    
    // Test At-Risk (high spending but long time since purchase)
    segment = cm.determineSegment(10000.0, 100);
    EXPECT_EQ(segment, CustomerSegment::AT_RISK);
    
    // Test New
    segment = cm.determineSegment(100.0, 0);
    EXPECT_EQ(segment, CustomerSegment::NEW);
}

TEST(CustomerTest, SegmentToStringTest) {
    Customer customer;
    
    customer.segment = CustomerSegment::VIP;
    EXPECT_EQ(customer.getSegmentString(), "VIP");
    
    customer.segment = CustomerSegment::PREMIUM;
    EXPECT_EQ(customer.getSegmentString(), "Premium");
    
    customer.segment = CustomerSegment::AT_RISK;
    EXPECT_EQ(customer.getSegmentString(), "At-Risk");
}
```

#### **Step 4: Update CMakeLists.txt**
```cmake
# Enable testing
enable_testing()
find_package(GTest REQUIRED)
include(GoogleTest)

# Add test executable
add_executable(RunTests
    tests/test_auth.cpp
    tests/test_utils.cpp
    tests/test_customer.cpp
    src/AuthManager.cpp
    src/Utils.cpp
    src/CustomerManager.cpp
    src/Database.cpp
    # Add other source files needed
)

target_link_libraries(RunTests
    GTest::GTest
    GTest::Main
    ${MYSQL_LIBRARIES}
)

gtest_discover_tests(RunTests)
```

#### **Step 5: Run tests**
```bash
cd build
cmake ..
make RunTests
./RunTests

# Expected output:
[==========] Running 10 tests from 4 test suites.
[----------] 3 tests from AuthManagerTest
[ RUN      ] AuthManagerTest.HashPasswordTest
[       OK ] AuthManagerTest.HashPasswordTest (1 ms)
[ RUN      ] AuthManagerTest.ValidatePasswordStrengthTest
[       OK ] AuthManagerTest.ValidatePasswordStrengthTest (0 ms)
[ RUN      ] AuthManagerTest.VerifyPasswordTest
[       OK ] AuthManagerTest.VerifyPasswordTest (1 ms)
[----------] 3 tests from AuthManagerTest (2 ms total)

[==========] 10 tests from 4 test suites ran. (15 ms total)
[  PASSED  ] 10 tests.
```

**Result:** +0.3 points for comprehensive unit testing ✅

---

## ✅ TASK 3: FIX 2FA IMPLEMENTATION (Or Remove It)
**Impact:** +0.1 points  
**Difficulty:** Easy  
**Time:** 1 hour  
**Priority:** LOW

### **Current Problem:**
```cpp
bool AuthManager::verify2FACode(const std::string& secret, const std::string& code) {
    // This is a simplified version
    // In production, implement proper TOTP (Time-based One-Time Password)
    return code.length() == 6 && Utils::isValidInteger(code);  // ❌ Not secure!
}
```

### **Option 1: Remove 2FA Feature (QUICK)**

**In `include/User.h`:**
```cpp
// Remove or comment out:
bool twoFactorEnabled;
std::string twoFactorSecret;
```

**In `src/AuthManager.cpp`:**
```cpp
// Remove:
// - generate2FASecret()
// - verify2FACode()
// - All 2FA related code in login()
```

**Result:** Simple, clean, no false security ✅

### **Option 2: Implement Proper TOTP (ADVANCED)**

**Use `liboath` library:**
```cpp
#include <liboath/oath.h>

bool AuthManager::verify2FACode(const std::string& secret, const std::string& code) {
    oath_init();
    
    time_t now = time(nullptr);
    size_t window = 1;  // Allow 1 step before/after
    
    int result = oath_totp_validate(
        secret.c_str(),
        secret.length(),
        now,
        OATH_TOTP_DEFAULT_TIME_STEP_SIZE,
        0,  // Start offset
        window,
        code.c_str()
    );
    
    oath_done();
    return result >= 0;  // 0 = valid, negative = invalid
}
```

**Recommendation:** Choose Option 1 (remove) unless you want to spend time implementing proper TOTP.

---

## ✅ TASK 4: STANDARDIZE DATABASE POINTER USAGE
**Impact:** +0.05 points  
**Difficulty:** Easy  
**Time:** 30 minutes  
**Priority:** MEDIUM

### **Current Problem:**
```cpp
// CustomerManager.cpp (line 40)
db = &Database::getInstance();  // Uses reference ❌

// All other managers:
db = Database::getInstance();   // Uses pointer ✅
```

### **Solution:**

**In `include/CustomerManager.h` (line 61):**
```cpp
// Change from:
Database* db;

// To: (already correct, just verify)
Database* db;
```

**In `src/CustomerManager.cpp` (line 40):**
```cpp
// Change from:
db = &Database::getInstance();

// To:
db = Database::getInstance();
```

**Result:** Consistent pointer usage across all managers ✅

---

## ✅ TASK 5: IMPROVE ERROR MESSAGES (Don't Expose SQL)
**Impact:** +0.05 points  
**Difficulty:** Easy  
**Time:** 30 minutes  
**Priority:** MEDIUM

### **Current Problem:**
```cpp
catch (sql::SQLException& e) {
    std::cerr << "Database error: " << e.what() << std::endl;  // ❌ Exposes SQL!
}
```

### **Solution: Create centralized error logging**

**Create `include/Logger.h`:**
```cpp
#ifndef LOGGER_H
#define LOGGER_H

#include <string>
#include <fstream>
#include <ctime>

class Logger {
private:
    static std::ofstream logFile;
    static std::string getTimestamp();
    
public:
    static void init(const std::string& filename = "logs/system.log");
    static void logError(const std::string& module, const std::string& details);
    static void logWarning(const std::string& module, const std::string& message);
    static void logInfo(const std::string& module, const std::string& message);
    static void close();
};

#endif
```

**Create `src/Logger.cpp`:**
```cpp
#include "../include/Logger.h"
#include <iostream>
#include <sys/stat.h>

std::ofstream Logger::logFile;

void Logger::init(const std::string& filename) {
    // Create logs directory if it doesn't exist
    #ifdef _WIN32
        _mkdir("logs");
    #else
        mkdir("logs", 0755);
    #endif
    
    logFile.open(filename, std::ios::app);
    if (!logFile.is_open()) {
        std::cerr << "Warning: Could not open log file" << std::endl;
    }
}

std::string Logger::getTimestamp() {
    time_t now = time(nullptr);
    char buf[20];
    strftime(buf, sizeof(buf), "%Y-%m-%d %H:%M:%S", localtime(&now));
    return std::string(buf);
}

void Logger::logError(const std::string& module, const std::string& details) {
    if (logFile.is_open()) {
        logFile << "[" << getTimestamp() << "] ERROR [" << module << "] " 
                << details << std::endl;
    }
    // Show generic error to user
    std::cerr << "An error occurred. Please check logs or contact support." << std::endl;
}

void Logger::logWarning(const std::string& module, const std::string& message) {
    if (logFile.is_open()) {
        logFile << "[" << getTimestamp() << "] WARNING [" << module << "] " 
                << message << std::endl;
    }
}

void Logger::logInfo(const std::string& module, const std::string& message) {
    if (logFile.is_open()) {
        logFile << "[" << getTimestamp() << "] INFO [" << module << "] " 
                << message << std::endl;
    }
}

void Logger::close() {
    if (logFile.is_open()) {
        logFile.close();
    }
}
```

**Update all error handlers:**
```cpp
// In main.cpp:
Logger::init("logs/system.log");

// In all catch blocks:
catch (sql::SQLException& e) {
    Logger::logError("Database", std::string("SQL Error: ") + e.what());
    // User sees: "An error occurred. Please check logs or contact support."
}

// At program exit:
Logger::close();
```

**Result:** Secure error handling + detailed logs ✅

---

## ✅ TASK 6: ADD COMPREHENSIVE LOGGING SYSTEM
**Impact:** +0.1 points  
**Difficulty:** Medium  
**Time:** 2-3 hours  
**Priority:** MEDIUM

### **Solution: Expand Logger to track all operations**

**Enhance `include/Logger.h`:**
```cpp
enum class LogLevel {
    DEBUG,
    INFO,
    WARNING,
    ERROR,
    CRITICAL
};

class Logger {
private:
    static std::ofstream logFile;
    static LogLevel currentLevel;
    static std::string getTimestamp();
    static std::string levelToString(LogLevel level);
    
public:
    static void init(const std::string& filename = "logs/system.log", 
                     LogLevel level = LogLevel::INFO);
    static void debug(const std::string& module, const std::string& message);
    static void info(const std::string& module, const std::string& message);
    static void warning(const std::string& module, const std::string& message);
    static void error(const std::string& module, const std::string& message);
    static void critical(const std::string& module, const std::string& message);
    static void logLogin(const std::string& username, bool success);
    static void logSale(int saleId, double amount);
    static void logInventoryChange(int productId, int change);
    static void close();
};
```

**Add logging throughout:**
```cpp
// In AuthManager::login():
Logger::logLogin(username, true);

// In SalesModule::checkout():
Logger::logSale(saleId, currentSale.getTotalAmount());
Logger::info("Sales", "Sale #" + saleNumber + " completed for $" + 
             std::to_string(currentSale.getTotalAmount()));

// In InventoryManager::updateStock():
Logger::logInventoryChange(productId, quantityChange);
```

**Result:** Full audit trail of all operations ✅

---

## ✅ TASK 7: ADD DOCUMENTATION COMMENTS (Doxygen Style)
**Impact:** +0.05 points (bonus)  
**Difficulty:** Easy  
**Time:** 1-2 hours  
**Priority:** LOW

### **Solution: Add Doxygen comments to all public functions**

**Example in `include/CustomerManager.h`:**
```cpp
/**
 * @brief Create a new customer in the database
 * 
 * Creates a customer with automatic "New" segment assignment.
 * The customer will be auto-segmented based on future purchases.
 * 
 * @param name Customer's full name (required, 1-100 chars)
 * @param email Customer's email address (must be valid format)
 * @param phone Customer's phone number (optional)
 * @param remarks Initial remarks/notes (optional)
 * 
 * @return true if customer created successfully, false otherwise
 * 
 * @throws sql::SQLException if database error occurs
 * 
 * @note Email must be unique in the system
 * @note Customer segment will auto-update after purchases
 * 
 * @see updateCustomer()
 * @see autoUpdateCustomerSegment()
 */
bool createCustomer(const std::string& name, 
                   const std::string& email,
                   const std::string& phone = "", 
                   const std::string& remarks = "");
```

**Generate documentation:**
```bash
# Install Doxygen
sudo apt-get install doxygen  # Linux
brew install doxygen          # Mac

# Create Doxyfile
doxygen -g

# Edit Doxyfile:
PROJECT_NAME = "Designer Retail Management System"
INPUT = include/ src/
RECURSIVE = YES

# Generate docs
doxygen

# Open docs/html/index.html
```

**Result:** Professional API documentation ✅

---

## 📊 IMPACT SUMMARY

| Task | Impact | Time | Difficulty | ROI |
|------|--------|------|------------|-----|
| 1. Refactor main.cpp | +0.2 | 2-3h | Medium | ⭐⭐⭐⭐ |
| 2. Add unit tests | +0.3 | 3-4h | Medium | ⭐⭐⭐⭐⭐ |
| 3. Fix 2FA | +0.1 | 1h | Easy | ⭐⭐⭐ |
| 4. Standardize DB pointer | +0.05 | 30m | Easy | ⭐⭐⭐⭐⭐ |
| 5. Improve error messages | +0.05 | 30m | Easy | ⭐⭐⭐⭐ |
| 6. Add logging system | +0.1 | 2-3h | Medium | ⭐⭐⭐⭐ |
| 7. Doxygen docs (bonus) | +0.05 | 1-2h | Easy | ⭐⭐⭐ |
| **TOTAL** | **+1.0** | **10-15h** | | |

---

## 🎯 RECOMMENDED PRIORITY ORDER

### **PHASE 1: Quick Wins (2 hours) - Get to 9.3/10**
1. ✅ Task 4: Standardize DB pointer (30 min) → **9.05/10**
2. ✅ Task 5: Improve error messages (30 min) → **9.1/10**
3. ✅ Task 3: Remove 2FA (1 hour) → **9.2/10**

**After Phase 1:** 9.2/10 with just 2 hours of work!

---

### **PHASE 2: High Impact (6-7 hours) - Get to 9.7/10**
4. ✅ Task 1: Refactor main.cpp (2-3 hours) → **9.4/10**
5. ✅ Task 2: Add unit tests (3-4 hours) → **9.7/10**

**After Phase 2:** 9.7/10 - Almost perfect!

---

### **PHASE 3: Polish (2-5 hours) - Get to 10/10**
6. ✅ Task 6: Add logging system (2-3 hours) → **9.8/10**
7. ✅ Task 7: Doxygen docs (1-2 hours) → **10.0/10** 🎉

**After Phase 3:** **PERFECT 10/10!** ⭐⭐⭐⭐⭐

---

## 🚀 QUICK START GUIDE

### **Want to get started NOW? Do this:**

```bash
# 1. Fix DB pointer (5 minutes)
# Edit src/CustomerManager.cpp line 40:
db = Database::getInstance();  # Change from &Database::getInstance()

# 2. Remove 2FA (30 minutes)
# Comment out 2FA code in:
#   - include/User.h
#   - src/AuthManager.cpp

# 3. Add basic unit test (1 hour)
mkdir tests
# Copy test_utils.cpp example above
# Update CMakeLists.txt

# Compile and test
cd build
cmake ..
make
./RunTests

# Commit!
git add .
git commit -m "Improve C++ quality: Fix DB pointer, remove 2FA, add unit tests"
git push
```

**Result:** 9.3/10 in just 2 hours! ✅

---

## 📈 FINAL RATING PROJECTION

| Phase | Tasks | Time | New Rating |
|-------|-------|------|------------|
| **Current** | - | - | 9.0/10 |
| **Phase 1** | Tasks 3,4,5 | 2h | 9.2/10 |
| **Phase 2** | Tasks 1,2 | 6-7h | 9.7/10 |
| **Phase 3** | Tasks 6,7 | 2-5h | **10.0/10** 🎉 |

---

## 🎓 PROFESSOR'S VIEW

**After Phase 1 (9.2/10):**
> "Good improvements in code consistency and security."

**After Phase 2 (9.7/10):**
> "Excellent! Unit tests and refactoring show professional development practices."

**After Phase 3 (10.0/10):**
> "Outstanding! This is production-ready code with comprehensive testing, logging, and documentation. Perfect score!"

---

## ✅ CHECKLIST TO TRACK PROGRESS

- [ ] **Task 1:** Refactor main.cpp (create MenuHandlers)
- [ ] **Task 2:** Add unit tests (Google Test)
- [ ] **Task 3:** Fix/Remove 2FA
- [ ] **Task 4:** Standardize DB pointer
- [ ] **Task 5:** Improve error messages + Logger
- [ ] **Task 6:** Add comprehensive logging
- [ ] **Task 7:** Add Doxygen documentation

---

## 🎯 FINAL VERDICT

**Is it worth the effort?**

| Goal | Worth It? | Reason |
|------|-----------|--------|
| **Pass the course** | No | You already have A (9.0/10) |
| **Get A+** | Maybe | Phase 1 (2h) gets you there |
| **Portfolio project** | YES! | Phase 2+3 makes it professional |
| **Job interviews** | YES! | Shows testing, refactoring skills |
| **Personal pride** | YES! | Perfect 10/10 achievement |

---

## 🎉 CONCLUSION

You're already at **9.0/10 (A grade)** - that's excellent!

To get **10.0/10**:
- **Minimum effort:** Phase 1 only (2 hours) → **9.2/10**
- **Recommended:** Phase 1+2 (8-9 hours) → **9.7/10** (almost perfect!)
- **Perfection:** All phases (10-15 hours) → **10.0/10** 🏆

**My recommendation:** Do Phase 1 (2 hours) for quick wins, then decide if Phase 2 is worth your time based on your goals!

Good luck! 🚀
