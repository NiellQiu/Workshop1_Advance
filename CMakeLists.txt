cmake_minimum_required(VERSION 3.10)
project(DesignerRetailSystem VERSION 1.0.0)

# Set C++ Standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Set build type if not specified
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

# Compiler flags for error handling and optimization
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -Wpedantic")
set(CMAKE_CXX_FLAGS_DEBUG "-g -O0")
set(CMAKE_CXX_FLAGS_RELEASE "-O3 -DNDEBUG")

# Find required packages
find_package(OpenSSL REQUIRED)

# MySQL Connector/C++ paths (adjust these for your system)
# For Windows with XAMPP
if(WIN32)
    set(MYSQL_CONNECTOR_INCLUDE_DIR "C:/Program Files/MySQL/MySQL Connector C++ 8.0/include")
    set(MYSQL_CONNECTOR_LIB_DIR "C:/Program Files/MySQL/MySQL Connector C++ 8.0/lib64/vs14")
    set(MYSQL_CONNECTOR_LIBS mysqlcppconn)
# For Linux
else()
    find_path(MYSQL_CONNECTOR_INCLUDE_DIR 
        NAMES mysql_connection.h
        PATHS /usr/include/mysql-cppconn-8 
              /usr/local/include/mysql-cppconn-8
              /usr/include/cppconn
              /usr/local/include/cppconn
    )
    
    find_library(MYSQL_CONNECTOR_LIBS
        NAMES mysqlcppconn mysqlcppconn8
        PATHS /usr/lib
              /usr/local/lib
              /usr/lib/x86_64-linux-gnu
    )
endif()

# Include directories
include_directories(
    ${PROJECT_SOURCE_DIR}/include
    ${MYSQL_CONNECTOR_INCLUDE_DIR}
    ${OPENSSL_INCLUDE_DIR}
)

# Link directories
link_directories(
    ${MYSQL_CONNECTOR_LIB_DIR}
)

# Source files
set(SOURCES
    src/main.cpp
    src/Database.cpp
    src/Config.cpp
    src/User.cpp
    src/AuthManager.cpp
    src/UserManager.cpp
    src/Product.cpp
    src/InventoryManager.cpp
    src/SalesModule.cpp
    src/ReportingModule.cpp
    src/CustomerManager.cpp
    src/MenuHandlers.cpp
    src/Logger.cpp
    src/Utils.cpp
    src/AIRecommendations.cpp
    src/AIForecasting.cpp
    src/AIAnalytics.cpp
)

# Header files
set(HEADERS
    include/Database.h
    include/Config.h
    include/User.h
    include/AuthManager.h
    include/UserManager.h
    include/Product.h
    include/InventoryManager.h
    include/SalesModule.h
    include/ReportingModule.h
    include/CustomerManager.h
    include/MenuHandlers.h
    include/Logger.h
    include/Utils.h
    include/AIRecommendations.h
    include/AIForecasting.h
    include/AIAnalytics.h
)

# Create executable
add_executable(${PROJECT_NAME} ${SOURCES} ${HEADERS})

# Link libraries
target_link_libraries(${PROJECT_NAME}
    ${MYSQL_CONNECTOR_LIBS}
    OpenSSL::SSL
    OpenSSL::Crypto
)

# Platform-specific libraries
if(UNIX)
    target_link_libraries(${PROJECT_NAME} pthread)
endif()

# Install targets
install(TARGETS ${PROJECT_NAME}
    RUNTIME DESTINATION bin
)

# Create necessary directories
file(MAKE_DIRECTORY ${CMAKE_BINARY_DIR}/receipts)
file(MAKE_DIRECTORY ${CMAKE_BINARY_DIR}/reports)
file(MAKE_DIRECTORY ${CMAKE_BINARY_DIR}/logs)

# Copy database schema to build directory
configure_file(
    ${PROJECT_SOURCE_DIR}/database_schema.sql
    ${CMAKE_BINARY_DIR}/database_schema.sql
    COPYONLY
)

# Print configuration summary
message(STATUS "==============================================")
message(STATUS "Designer Retail Management System - Build Configuration")
message(STATUS "==============================================")
message(STATUS "Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "C++ Standard: ${CMAKE_CXX_STANDARD}")
message(STATUS "MySQL Connector Include: ${MYSQL_CONNECTOR_INCLUDE_DIR}")
message(STATUS "MySQL Connector Libs: ${MYSQL_CONNECTOR_LIBS}")
message(STATUS "OpenSSL Include: ${OPENSSL_INCLUDE_DIR}")
message(STATUS "==============================================")
