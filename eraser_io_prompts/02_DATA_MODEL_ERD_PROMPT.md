# ERASER.IO PROMPT - DATA MODEL (ERD)
## Designer Retail Management System

**Instructions:** Copy the prompt below and paste it into https://www.eraser.io/ai

---

## PROMPT FOR ERASER.IO:

Create a comprehensive Entity-Relationship Diagram (ERD) for a Designer Retail Management System with the following specifications:

### DATABASE: MySQL 8.x, InnoDB Engine, UTF8MB4 Character Set

### ENTITIES AND ATTRIBUTES:

**ENTITY 1: users**
Primary Key: user_id (INT, AUTO_INCREMENT)
Attributes:
- username (VARCHAR(50), UNIQUE, NOT NULL)
- password_hash (VARCHAR(255), NOT NULL) - SHA-256 hashed
- email (VARCHAR(100), UNIQUE, NOT NULL)
- full_name (VARCHAR(100), NOT NULL)
- role (ENUM: 'Superadmin', 'Admin', 'Sales Associate', 'Store Manager', NOT NULL)
- is_active (BOOLEAN, DEFAULT TRUE)
- two_factor_enabled (BOOLEAN, DEFAULT FALSE)
- two_factor_secret (VARCHAR(100), NULLABLE)
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)
- updated_at (TIMESTAMP, ON UPDATE CURRENT_TIMESTAMP)
- last_login (TIMESTAMP, NULLABLE)

Indexes:
- PRIMARY KEY (user_id)
- UNIQUE INDEX (username)
- UNIQUE INDEX (email)
- INDEX (role)
- INDEX (is_active)

---

**ENTITY 2: customers**
Primary Key: customer_id (INT, AUTO_INCREMENT)
Attributes:
- name (VARCHAR(150), NOT NULL)
- email (VARCHAR(100), UNIQUE, NOT NULL)
- phone (VARCHAR(20), NULLABLE)
- customer_segment (ENUM: 'VIP', 'Premium', 'Regular', 'New', 'At-Risk', DEFAULT 'New')
- total_purchases (DECIMAL(12,2), DEFAULT 0.00)
- loyalty_points (INT, DEFAULT 0)
- last_purchase_date (DATE, NULLABLE)
- remarks (TEXT, NULLABLE) - Auto-generated notes
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)
- updated_at (TIMESTAMP, ON UPDATE CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (customer_id)
- UNIQUE INDEX (email)
- INDEX (customer_segment)
- INDEX (total_purchases)

---

**ENTITY 3: categories**
Primary Key: category_id (INT, AUTO_INCREMENT)
Attributes:
- category_name (VARCHAR(100), UNIQUE, NOT NULL)
- description (TEXT, NULLABLE)
- tax_rate (DECIMAL(5,2), DEFAULT 0.00) - Example: 0.08 = 8%
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (category_id)
- UNIQUE INDEX (category_name)

---

**ENTITY 4: products**
Primary Key: product_id (INT, AUTO_INCREMENT)
Attributes:
- barcode (VARCHAR(50), UNIQUE, NOT NULL)
- product_name (VARCHAR(200), NOT NULL)
- description (TEXT, NULLABLE)
- category_id (INT, FOREIGN KEY, NULLABLE)
- price (DECIMAL(10,2), NOT NULL)
- cost (DECIMAL(10,2), NOT NULL)
- stock_quantity (INT, DEFAULT 0)
- reorder_level (INT, DEFAULT 10)
- supplier (VARCHAR(100), NULLABLE)
- is_active (BOOLEAN, DEFAULT TRUE)
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)
- updated_at (TIMESTAMP, ON UPDATE CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (product_id)
- UNIQUE INDEX (barcode)
- INDEX (product_name)
- INDEX (category_id)
- INDEX (stock_quantity)
- INDEX (is_active)

---

**ENTITY 5: sales**
Primary Key: sale_id (INT, AUTO_INCREMENT)
Attributes:
- customer_id (INT, FOREIGN KEY, NULLABLE) - NULL for walk-in customers
- sale_number (VARCHAR(50), UNIQUE, NOT NULL) - Format: S[YYYYMMDD][Sequence]
- user_id (INT, FOREIGN KEY, NOT NULL) - Staff who processed sale
- subtotal (DECIMAL(10,2), NOT NULL)
- discount_amount (DECIMAL(10,2), DEFAULT 0.00)
- discount_type (ENUM: 'PERCENTAGE', 'FIXED', 'COUPON', NULLABLE)
- discount_value (VARCHAR(50), NULLABLE)
- tax_amount (DECIMAL(10,2), DEFAULT 0.00)
- total_amount (DECIMAL(10,2), NOT NULL)
- payment_method (ENUM: 'CASH', 'CARD', 'MOBILE', 'CHECK', NOT NULL)
- payment_amount (DECIMAL(10,2), NOT NULL)
- change_amount (DECIMAL(10,2), DEFAULT 0.00)
- loyalty_points_earned (INT, DEFAULT 0)
- sale_status (ENUM: 'COMPLETED', 'REFUNDED', 'PARTIAL_REFUND', DEFAULT 'COMPLETED')
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (sale_id)
- UNIQUE INDEX (sale_number)
- INDEX (customer_id)
- INDEX (user_id)
- INDEX (created_at)
- INDEX (sale_status)

---

**ENTITY 6: sale_items**
Primary Key: item_id (INT, AUTO_INCREMENT)
Attributes:
- sale_id (INT, FOREIGN KEY, NOT NULL)
- product_id (INT, FOREIGN KEY, NOT NULL)
- quantity (INT, NOT NULL)
- unit_price (DECIMAL(10,2), NOT NULL) - Price at time of sale
- subtotal (DECIMAL(10,2), NOT NULL) - quantity × unit_price
- tax_amount (DECIMAL(10,2), DEFAULT 0.00)
- total (DECIMAL(10,2), NOT NULL) - subtotal + tax_amount

Indexes:
- PRIMARY KEY (item_id)
- INDEX (sale_id)
- INDEX (product_id)

---

**ENTITY 7: inventory_transactions**
Primary Key: transaction_id (INT, AUTO_INCREMENT)
Attributes:
- product_id (INT, FOREIGN KEY, NOT NULL)
- transaction_type (ENUM: 'SALE', 'RESTOCK', 'ADJUSTMENT', 'AUDIT', 'RETURN', NOT NULL)
- quantity (INT, NOT NULL) - Positive for additions, negative for reductions
- previous_quantity (INT, NOT NULL)
- new_quantity (INT, NOT NULL)
- user_id (INT, FOREIGN KEY, NOT NULL)
- notes (TEXT, NULLABLE)
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (transaction_id)
- INDEX (product_id)
- INDEX (transaction_type)
- INDEX (created_at)

---

**ENTITY 8: activity_logs**
Primary Key: log_id (INT, AUTO_INCREMENT)
Attributes:
- user_id (INT, FOREIGN KEY, NOT NULL)
- activity_type (VARCHAR(50), NOT NULL)
- description (TEXT, NULLABLE)
- ip_address (VARCHAR(45), NULLABLE) - IPv4 or IPv6
- created_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (log_id)
- INDEX (user_id)
- INDEX (activity_type)
- INDEX (created_at)

---

**ENTITY 9: login_attempts**
Primary Key: attempt_id (INT, AUTO_INCREMENT)
Attributes:
- username (VARCHAR(50), NOT NULL)
- ip_address (VARCHAR(45), NULLABLE)
- success (BOOLEAN, NOT NULL)
- attempt_time (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (attempt_id)
- INDEX (username)
- INDEX (attempt_time)

---

**ENTITY 10: reports**
Primary Key: report_id (INT, AUTO_INCREMENT)
Attributes:
- report_type (VARCHAR(50), NOT NULL)
- report_name (VARCHAR(200), NOT NULL)
- parameters (TEXT, NULLABLE) - JSON format
- user_id (INT, FOREIGN KEY, NULLABLE)
- generated_at (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP)

Indexes:
- PRIMARY KEY (report_id)
- INDEX (report_type)
- INDEX (generated_at)

---

### RELATIONSHIPS:

**RELATIONSHIP 1: users → activity_logs**
- Type: One-to-Many
- Cardinality: 1:N
- Foreign Key: activity_logs.user_id → users.user_id
- On Delete: CASCADE
- On Update: CASCADE
- Description: Each user can have many activity logs

**RELATIONSHIP 2: users → sales**
- Type: One-to-Many
- Cardinality: 1:N
- Foreign Key: sales.user_id → users.user_id
- On Delete: CASCADE
- On Update: CASCADE
- Description: Each user (staff) can process many sales

**RELATIONSHIP 3: users → inventory_transactions**
- Type: One-to-Many
- Cardinality: 1:N
- Foreign Key: inventory_transactions.user_id → users.user_id
- On Delete: CASCADE
- On Update: CASCADE
- Description: Each user can perform many inventory transactions

**RELATIONSHIP 4: customers → sales**
- Type: One-to-Many
- Cardinality: 1:N (Optional on sales side)
- Foreign Key: sales.customer_id → customers.customer_id
- On Delete: SET NULL
- On Update: CASCADE
- Description: Each customer can make many purchases; sales can be walk-in (NULL customer)

**RELATIONSHIP 5: categories → products**
- Type: One-to-Many
- Cardinality: 1:N (Optional on products side)
- Foreign Key: products.category_id → categories.category_id
- On Delete: SET NULL
- On Update: CASCADE
- Description: Each category contains many products; products can exist without category

**RELATIONSHIP 6: products → sale_items**
- Type: One-to-Many
- Cardinality: 1:N
- Foreign Key: sale_items.product_id → products.product_id
- On Delete: CASCADE
- On Update: CASCADE
- Description: Each product can be in many sale line items

**RELATIONSHIP 7: products → inventory_transactions**
- Type: One-to-Many
- Cardinality: 1:N
- Foreign Key: inventory_transactions.product_id → products.product_id
- On Delete: CASCADE
- On Update: CASCADE
- Description: Each product has many inventory transactions

**RELATIONSHIP 8: sales → sale_items**
- Type: One-to-Many
- Cardinality: 1:N
- Foreign Key: sale_items.sale_id → sales.sale_id
- On Delete: CASCADE
- On Update: CASCADE
- Description: Each sale contains one or more line items

**RELATIONSHIP 9: users → reports**
- Type: One-to-Many
- Cardinality: 1:N (Optional)
- Foreign Key: reports.user_id → users.user_id
- On Delete: SET NULL
- On Update: CASCADE
- Description: Each user can generate many reports

---

### DATABASE TRIGGERS:

**TRIGGER 1: after_sale_update_customer**
- Event: AFTER INSERT ON sales
- For Each Row: YES
- Logic:
  - IF NEW.customer_id IS NOT NULL THEN
  - UPDATE customers SET:
    - total_purchases = SUM(all completed sales)
    - loyalty_points = SUM(all loyalty_points_earned)
    - last_purchase_date = NOW()
  - CALL auto_update_customer_segment(customer_id)

**STORED PROCEDURE: auto_update_customer_segment**
- Parameters: IN customer_id INT
- Logic:
  - Get total_purchases for customer
  - IF total >= 20000 THEN segment = 'VIP'
  - ELSEIF total >= 5000 THEN segment = 'Premium'
  - ELSEIF total >= 500 THEN segment = 'Regular'
  - ELSE segment = 'New'
  - UPDATE customers SET customer_segment, remarks

---

### DIAGRAM REQUIREMENTS:

**Visual Elements:**
- Use Crow's Foot notation for relationships
- Show cardinality (1, N) on both ends
- Indicate optional relationships with open circles
- Indicate mandatory relationships with perpendicular lines
- Use different colors for:
  - Core entities (users, sales, products, customers) - Blue
  - Transaction entities (sale_items, inventory_transactions) - Green
  - Audit entities (activity_logs, login_attempts, reports) - Orange
  - Support entities (categories) - Yellow
- Show primary keys with (PK) notation
- Show foreign keys with (FK) notation
- Show UNIQUE constraints with (U) notation
- Show NOT NULL constraints with asterisk (*)
- Draw clear relationship lines with labels
- Include CASCADE/SET NULL rules on relationships

**Normalization:**
- Diagram is in Third Normal Form (3NF)
- No partial dependencies
- No transitive dependencies
- All foreign keys properly defined

**Additional Notes:**
- Add annotation showing trigger after_sale_update_customer
- Add note about customer_id being NULL for walk-in sales
- Add note about password_hash being SHA-256 (64 characters)
- Add note about loyalty_points calculation (1 point = $1)
- Add note about automatic segmentation based on total_purchases

**OUTPUT FORMAT:**
- Generate as an Entity-Relationship Diagram
- Use Crow's Foot notation
- Include all entities, attributes, and relationships
- Show all foreign key constraints
- Add legend for notation
- Make it suitable for database design documentation

---

**END OF PROMPT**
