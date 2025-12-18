#ifndef DATABASE_H
#define DATABASE_H

#include <mysql_driver.h>
#include <mysql_connection.h>
#include <cppconn/statement.h>
#include <cppconn/prepared_statement.h>
#include <cppconn/resultset.h>
#include <cppconn/exception.h>
#include <memory>
#include <string>
#include <mutex>

/**
 * Singleton Database Connection Manager
 * Handles MySQL connection pooling and thread-safe operations
 * 
 * Features:
 * - Thread-safe singleton pattern
 * - MySQL 8.0+ caching_sha2_password support
 * - Automatic SSL configuration
 * - Connection pooling and auto-reconnect
 * - Transaction management
 * - Prepared statements for SQL injection prevention
 */
class Database {
private:
    static std::unique_ptr<Database> instance;
    static std::mutex mutex_;
    
    sql::mysql::MySQL_Driver* driver;
    std::unique_ptr<sql::Connection> connection;
    
    std::string host;
    std::string user;
    std::string password;
    std::string database;
    int port;
    
    // Private constructor for Singleton
    Database();
    
    // Delete copy constructor and assignment operator
    Database(const Database&) = delete;
    Database& operator=(const Database&) = delete;
    
public:
    ~Database();
    
    /**
     * Get singleton instance
     */
    static Database* getInstance();
    
    /**
     * Initialize database connection
     */
    bool connect(const std::string& host, const std::string& user, 
                 const std::string& password, const std::string& database, 
                 int port = 3306);
    
    /**
     * Reconnect to database if connection is lost
     */
    bool reconnect();
    
    /**
     * Check if connection is alive
     */
    bool isConnected();
    
    /**
     * Get database connection
     */
    sql::Connection* getConnection();
    
    /**
     * Execute a query (for SELECT statements)
     */
    std::unique_ptr<sql::ResultSet> executeQuery(const std::string& query);
    
    /**
     * Execute an update (for INSERT, UPDATE, DELETE)
     */
    int executeUpdate(const std::string& query);
    
    /**
     * Create a prepared statement
     */
    std::unique_ptr<sql::PreparedStatement> prepareStatement(const std::string& query);
    
    /**
     * Begin transaction
     */
    void beginTransaction();
    
    /**
     * Commit transaction
     */
    void commit();
    
    /**
     * Rollback transaction
     */
    void rollback();
    
    /**
     * Escape string for SQL queries
     */
    std::string escapeString(const std::string& str);
};

#endif // DATABASE_H
