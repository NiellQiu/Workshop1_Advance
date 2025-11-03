#include "Database.h"
#include <iostream>
#include <stdexcept>

std::unique_ptr<Database> Database::instance = nullptr;
std::mutex Database::mutex_;

Database::Database() : driver(nullptr), connection(nullptr), port(3306) {
}

Database::~Database() {
    try {
        if (connection && !connection->isClosed()) {
            connection->close();
        }
    } catch (sql::SQLException& e) {
        std::cerr << "Error closing database connection: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error closing database connection" << std::endl;
    }
}

Database* Database::getInstance() {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!instance) {
        try {
            instance.reset(new Database());
        } catch (const std::bad_alloc& e) {
            std::cerr << "Memory allocation error creating Database instance: " 
                      << e.what() << std::endl;
            return nullptr;
        }
    }
    return instance.get();
}

bool Database::connect(const std::string& h, const std::string& u, 
                      const std::string& p, const std::string& d, int pt) {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        // Validate inputs
        if (h.empty() || u.empty() || d.empty()) {
            std::cerr << "Error: Database connection parameters cannot be empty" << std::endl;
            return false;
        }
        
        if (pt <= 0 || pt > 65535) {
            std::cerr << "Error: Invalid port number" << std::endl;
            return false;
        }
        
        // Store connection parameters
        host = h;
        user = u;
        password = p;
        database = d;
        port = pt;
        
        // Get MySQL driver
        driver = sql::mysql::get_mysql_driver_instance();
        if (!driver) {
            std::cerr << "Error: Failed to get MySQL driver instance" << std::endl;
            return false;
        }
        
        // Create connection properties for MySQL 8.0+ compatibility
        sql::ConnectOptionsMap connection_properties;
        
        // Basic connection settings
        connection_properties["hostName"] = sql::SQLString(host);
        connection_properties["port"] = port;  // Integer type is supported
        connection_properties["userName"] = sql::SQLString(user);
        connection_properties["password"] = sql::SQLString(password);
        connection_properties["schema"] = sql::SQLString(database);
        
        // Character set for proper Unicode support
        connection_properties["OPT_CHARSET_NAME"] = sql::SQLString("utf8mb4");
        
        // Enable auto-reconnect
        connection_properties["OPT_RECONNECT"] = true;
        
        // Support multiple statements in one query
        connection_properties["CLIENT_MULTI_STATEMENTS"] = true;
        
        // XAMPP FIX: Disable SSL completely for XAMPP compatibility
        connection_properties["sslMode"] = sql::mysql::SSL_MODE_DISABLED;
        connection_properties["sslEnforce"] = false;
        
        // Establish connection with new method
        connection.reset(driver->connect(connection_properties));
        if (!connection) {
            std::cerr << "\nERROR: Database connection failed!" << std::endl;
            std::cerr << "Check: XAMPP MySQL running? Database created?" << std::endl;
            return false;
        }
        
        // Verify connection is working
        if (connection->isClosed()) {
            std::cerr << "Error: Connection created but immediately closed" << std::endl;
            return false;
        }
        
        // Set connection properties for better error handling
        connection->setAutoCommit(true);
        
        std::cout << "Database connected successfully to " << database << std::endl;
        return true;
        
    } catch (sql::SQLException& e) {
        std::cerr << "\nDATABASE CONNECTION ERROR!" << std::endl;
        std::cerr << "Message: " << e.what() << std::endl;
        std::cerr << "Error Code: " << e.getErrorCode() << std::endl;
        std::cerr << "SQL State: " << e.getSQLState() << std::endl;
        
        if (e.getErrorCode() == 2026) {
            std::cerr << "\nSSL Error - This should NOT happen with the fix!" << std::endl;
            std::cerr << "Make sure you saved Database.cpp and rebuilt!" << std::endl;
        } else if (e.getErrorCode() == 2003) {
            std::cerr << "Cannot connect - Is XAMPP MySQL running?" << std::endl;
        } else if (e.getErrorCode() == 1045) {
            std::cerr << "Access denied - Check username/password in config.ini" << std::endl;
        } else if (e.getErrorCode() == 1049) {
            std::cerr << "Database not found - Import SQL files in phpMyAdmin" << std::endl;
        }
        
        return false;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error during connection: " << e.what() << std::endl;
        return false;
    } catch (const std::exception& e) {
        std::cerr << "Unexpected error during connection: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error during database connection" << std::endl;
        return false;
    }
}

bool Database::reconnect() {
    try {
        // Close existing connection (connect() will handle locking)
        {
            std::lock_guard<std::mutex> lock(mutex_);
            if (connection) {
                connection->close();
            }
        }
        
        // Call connect which has its own mutex lock
        return connect(host, user, password, database, port);
        
    } catch (sql::SQLException& e) {
        std::cerr << "Reconnection error: " << e.what() << std::endl;
        return false;
    } catch (...) {
        std::cerr << "Unknown error during reconnection" << std::endl;
        return false;
    }
}

bool Database::isConnected() {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        if (!connection) {
            return false;
        }
        
        return !connection->isClosed();
        
    } catch (sql::SQLException& e) {
        std::cerr << "Error checking connection status: " << e.what() << std::endl;
        return false;
    } catch (...) {
        return false;
    }
}

sql::Connection* Database::getConnection() {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        if (!connection || connection->isClosed()) {
            std::cerr << "Error: Database not connected" << std::endl;
            return nullptr;
        }
        return connection.get();
    } catch (...) {
        std::cerr << "Error: Cannot get connection" << std::endl;
        return nullptr;
    }
}

std::unique_ptr<sql::ResultSet> Database::executeQuery(const std::string& query) {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        // Check connection without calling isConnected() to avoid deadlock
        if (!connection || connection->isClosed()) {
            std::cerr << "Error: Cannot execute query - not connected" << std::endl;
            return nullptr;
        }
        
        if (query.empty()) {
            std::cerr << "Error: Query cannot be empty" << std::endl;
            return nullptr;
        }
        
        std::unique_ptr<sql::Statement> stmt(connection->createStatement());
        if (!stmt) {
            std::cerr << "Error: Failed to create statement" << std::endl;
            return nullptr;
        }
        
        std::unique_ptr<sql::ResultSet> res(stmt->executeQuery(query));
        return res;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Query execution error: " << e.what() << std::endl;
        std::cerr << "Query: " << query << std::endl;
        return nullptr;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error during query: " << e.what() << std::endl;
        return nullptr;
    } catch (...) {
        std::cerr << "Unknown error executing query" << std::endl;
        return nullptr;
    }
}

int Database::executeUpdate(const std::string& query) {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        // Check connection without calling isConnected() to avoid deadlock
        if (!connection || connection->isClosed()) {
            std::cerr << "Error: Cannot execute update - not connected" << std::endl;
            return -1;
        }
        
        if (query.empty()) {
            std::cerr << "Error: Query cannot be empty" << std::endl;
            return -1;
        }
        
        std::unique_ptr<sql::Statement> stmt(connection->createStatement());
        if (!stmt) {
            std::cerr << "Error: Failed to create statement" << std::endl;
            return -1;
        }
        
        int result = stmt->executeUpdate(query);
        return result;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Update execution error: " << e.what() << std::endl;
        std::cerr << "Query: " << query << std::endl;
        return -1;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error during update: " << e.what() << std::endl;
        return -1;
    } catch (...) {
        std::cerr << "Unknown error executing update" << std::endl;
        return -1;
    }
}

std::unique_ptr<sql::PreparedStatement> Database::prepareStatement(const std::string& query) {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        // Check connection without calling isConnected() to avoid deadlock
        if (!connection || connection->isClosed()) {
            std::cerr << "Error: Cannot prepare statement - not connected" << std::endl;
            return nullptr;
        }
        
        if (query.empty()) {
            std::cerr << "Error: Query cannot be empty" << std::endl;
            return nullptr;
        }
        
        std::unique_ptr<sql::PreparedStatement> pstmt(connection->prepareStatement(query));
        return pstmt;
        
    } catch (sql::SQLException& e) {
        std::cerr << "Prepare statement error: " << e.what() << std::endl;
        std::cerr << "Query: " << query << std::endl;
        return nullptr;
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error preparing statement: " << e.what() << std::endl;
        return nullptr;
    } catch (...) {
        std::cerr << "Unknown error preparing statement" << std::endl;
        return nullptr;
    }
}

void Database::beginTransaction() {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        if (connection && !connection->isClosed()) {
            connection->setAutoCommit(false);
        }
    } catch (sql::SQLException& e) {
        std::cerr << "Error beginning transaction: " << e.what() << std::endl;
        throw;
    } catch (...) {
        std::cerr << "Unknown error beginning transaction" << std::endl;
        throw;
    }
}

void Database::commit() {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        if (connection && !connection->isClosed()) {
            connection->commit();
            connection->setAutoCommit(true);
        }
    } catch (sql::SQLException& e) {
        std::cerr << "Error committing transaction: " << e.what() << std::endl;
        throw;
    } catch (...) {
        std::cerr << "Unknown error committing transaction" << std::endl;
        throw;
    }
}

void Database::rollback() {
    std::lock_guard<std::mutex> lock(mutex_);
    
    try {
        if (connection && !connection->isClosed()) {
            connection->rollback();
            connection->setAutoCommit(true);
        }
    } catch (sql::SQLException& e) {
        std::cerr << "Error rolling back transaction: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown error rolling back transaction" << std::endl;
    }
}

std::string Database::escapeString(const std::string& str) {
    std::string escaped;
    escaped.reserve(str.length() * 2); // Prevent reallocation
    
    try {
        for (char c : str) {
            switch (c) {
                case '\0': escaped += "\\0"; break;
                case '\n': escaped += "\\n"; break;
                case '\r': escaped += "\\r"; break;
                case '\\': escaped += "\\\\"; break;
                case '\'': escaped += "\\'"; break;
                case '\"': escaped += "\\\""; break;
                case '\x1a': escaped += "\\Z"; break;
                default: escaped += c; break;
            }
        }
    } catch (const std::bad_alloc& e) {
        std::cerr << "Memory allocation error escaping string: " << e.what() << std::endl;
        return str; // Return original on error
    }
    
    return escaped;
}
