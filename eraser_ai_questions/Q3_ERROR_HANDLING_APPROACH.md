# QUESTION 3: ERROR HANDLING INTEGRATION
## Designer Retail Management System

**For:** Eraser.io AI Flowchart Generation  
**Question:** "How should exceptions and error handling be integrated into the flowcharts?"

---

## ANSWER: **Hybrid Approach - Embed Critical + Centralized Fallback**

**Selected:** ✅ **Embed error handling at each process step** (for critical operations)  
**Plus:** ✅ **Show centralized global error handling** (for system-level errors)

---

## Why Hybrid Approach?

✅ **Academic Value:** Shows understanding of error types and appropriate handling strategies  
✅ **Real-World Accuracy:** Reflects actual implementation (local + global handlers)  
✅ **Comprehensive Documentation:** Demonstrates robust system design  
✅ **Reviewer Expectations:** System Analysis courses expect both strategies  

---

## Part 1: EMBEDDED ERROR HANDLING (Process-Level)

**Show inline error handling for these critical processes:**

### Example 1: Authentication Errors (EMBED IN LOGIN FLOWCHART)

```
User enters username and password
    ↓
Validate inputs (not empty)
    ↓
Hash password: SHA2(password, 256)
    ↓
Query database: SELECT * FROM users WHERE username = ?
    ↓
╱─────────────╲
│ User found? │
╲─────────────╱
  │           │
  YES         NO ← ERROR BRANCH
  │           │
  │           ▼
  │     ┌─────────────────────────────┐
  │     │ ERROR HANDLER (Local)       │
  │     ├─────────────────────────────┤
  │     │ 1. Log failed attempt       │
  │     │ 2. Display: "❌ Invalid    │
  │     │    username or password"    │
  │     │ 3. Pause 2 seconds          │
  │     │ 4. Offer retry or return    │
  │     └─────────────────────────────┘
  │                   │
  │           ╱───────────────╲
  │           │ Retry login?  │
  │           ╲───────────────╱
  │              YES│    │NO
  │                 │    └──> Return to main menu
  │                 └────────> Loop back to input
  ▼
[Continue authentication...]
```

### Example 2: Stock Validation Errors (EMBED IN SALES FLOWCHART)

```
User adds item: Quantity = 10
    ↓
Query product stock: stock_quantity = 3
    ↓
╱──────────────────────────╲
│ Quantity <= stock_qty?   │
╲──────────────────────────╱
  │                    │
  YES                  NO ← ERROR BRANCH
  │                    │
  │                    ▼
  │          ┌──────────────────────────┐
  │          │ ERROR HANDLER (Local)    │
  │          ├──────────────────────────┤
  │          │ Display:                 │
  │          │ "❌ Insufficient stock!" │
  │          │ "Available: 3 units"     │
  │          │                          │
  │          │ Options:                 │
  │          │ 1. Adjust to 3 units     │
  │          │ 2. Remove from cart      │
  │          │ 3. Cancel                │
  │          └──────────────────────────┘
  │                    │
  │          ╱─────────────────╲
  │          │ User choice?    │
  │          ╲─────────────────╱
  │           │      │      │
  │         Adjust Remove Cancel
  │           │      │      │
  ▼           ▼      ▼      ▼
[Add to cart] [Update] [Remove] [Return to menu]
```

### Example 3: Payment Validation (EMBED IN CHECKOUT FLOWCHART)

```
Total due: $264.56
User enters payment: $200.00
    ↓
╱──────────────────────────╲
│ payment >= total_due?    │
╲──────────────────────────╱
  │                    │
  YES                  NO ← ERROR BRANCH
  │                    │
  │                    ▼
  │          ┌──────────────────────────┐
  │          │ ERROR HANDLER (Local)    │
  │          ├──────────────────────────┤
  │          │ Display:                 │
  │          │ "❌ Insufficient payment"│
  │          │ "Amount due: $264.56"    │
  │          │ "You entered: $200.00"   │
  │          │ "Short by: $64.56"       │
  │          │                          │
  │          │ 💡 TIP: Enter correct    │
  │          │ amount or cancel         │
  │          └──────────────────────────┘
  │                    │
  │                    ├──> Loop back to payment input
  ▼
[Process payment...]
```

### Example 4: Database Transaction Errors (EMBED IN SALES)

```
BEGIN TRANSACTION
    ↓
INSERT INTO sales (customer_id, total_amount, ...)
    ↓
╱─────────────────╲
│ Insert success? │
╲─────────────────╱
  │           │
  YES         NO ← ERROR BRANCH
  │           │
  │           ▼
  │     ┌─────────────────────────────┐
  │     │ ERROR HANDLER (Local)       │
  │     ├─────────────────────────────┤
  │     │ 1. ROLLBACK TRANSACTION     │
  │     │ 2. Log to error_logs        │
  │     │ 3. Display: "❌ Transaction│
  │     │    failed. Cart preserved." │
  │     │                             │
  │     │ 💡 TIP: Please retry        │
  │     └─────────────────────────────┘
  │                   │
  │           ╱───────────────╲
  │           │ Retry once?   │
  │           ╲───────────────╱
  │              YES│    │NO
  │                 │    └──> Return to sales menu
  │                 └────────> BEGIN TRANSACTION (retry)
  │                              │
  │                              ╱──────────╲
  │                              │ Success? │
  │                              ╲──────────╱
  │                                YES│  │NO
  │                                   │  └──> CENTRAL ERROR HANDLER
  ▼                                   │
[Continue with sale_items...]         │
                                      ▼
                                [Central Error Handler]
```

---

## Part 2: CENTRALIZED ERROR HANDLING (System-Level)

**Create a separate "Error Handling Module" flowchart showing global error recovery:**

### Example 1: Database Connection Lost (GLOBAL)

```
┌──────────────────────────────────────┐
│ ERROR: Database Connection Lost     │
│ (Can occur from ANY module)          │
└──────────────────────────────────────┘
              │
              ▼
┌──────────────────────────────────────┐
│    CENTRAL ERROR HANDLER             │
└──────────────────────────────────────┘
              │
              ▼
Display: "❌ Database connection lost. Attempting to reconnect..."
              │
              ▼
    ┌─────────────────┐
    │ FOR i = 1 TO 3  │ (Retry loop)
    └─────────────────┘
              │
              ▼
    Wait 2 seconds
              │
              ▼
    Attempt reconnection
              │
              ▼
    ╱──────────────────╲
    │ Reconnected?     │
    ╲──────────────────╱
      │              │
      YES            NO
      │              │
      │              ├──> Continue loop (retry 2, 3)
      │              │
      ▼              ▼
Display "✅        [After 3 failed attempts]
Reconnected"              │
      │                   ▼
      │        Display: "❌ Could not reconnect"
      │        Display: "💡 Check XAMPP MySQL"
      │        Log: CONNECTION_FAILED
      │                   │
      │           ╱───────────────╲
      │           │ User action?  │
      │           ╲───────────────╱
      │             │          │
      │          Retry        Exit
      │             │          │
      │             └──────────┴──> (Return to appropriate state)
      ▼
Log: CONNECTION_RESTORED
      │
      ▼
Return to where error occurred
      │
      ▼
Resume operation
```

### Example 2: SQL Execution Error (GLOBAL)

```
SQL Query fails (any module)
    ↓
CENTRAL ERROR HANDLER
    ↓
ROLLBACK any active transaction
    ↓
Log to error_logs table:
  - error_type: 'SQL_ERROR'
  - error_message
  - query (sanitized)
  - user_id
  - timestamp
    ↓
Display: "❌ Database error occurred"
         "💡 TIP: Try again or contact support"
    ↓
╱────────────────╲
│ Error type?    │
╲────────────────╱
  │      │      │
  Dead   Constr Other
  lock   aint
  │      │      │
  │      │      └──> Return to safe state (main menu)
  │      │
  │      └──> Display specific message → Return to input
  │
  └──> Wait 1 second → Retry automatically (once)
         │
         ╱──────────╲
         │ Success? │
         ╲──────────╱
           YES│  │NO
              │  └──> Return to main menu
              ▼
         Continue operation
```

---

## Part 3: ERROR TYPES & HANDLING STRATEGY

### Critical Errors (EMBED in flowchart):

| Error Type | Where to Show | Handling Strategy |
|------------|---------------|-------------------|
| **Authentication failure** | Login flowchart | Inline: Show retry loop, account lockout |
| **Stock validation** | Sales flowchart | Inline: Show adjustment options |
| **Payment insufficient** | Checkout flowchart | Inline: Show retry with correct amount |
| **Input validation** | All input forms | Inline: Highlight field, allow correction |
| **Duplicate detection** | Add customer/product | Inline: Show existing record, offer cancel |

### System Errors (CENTRALIZED flowchart):

| Error Type | Handler | Recovery Strategy |
|------------|---------|-------------------|
| **DB connection lost** | Central | 3 retries with 2s delay → Exit if fails |
| **SQL execution error** | Central | Rollback → Log → Return to safe state |
| **Unexpected exception** | Central | Log → Display generic error → Main menu |
| **File I/O error** | Central | Suggest fixes → Retry or skip |
| **Memory allocation** | Central | Log critical error → Force exit |

---

## Color Coding Recommendation (for Eraser.io):

**Use these colors in flowcharts:**
- 🟢 **Green paths:** Successful operations (happy path)
- 🔴 **Red paths:** Error paths and error handlers
- 🟡 **Yellow/Orange:** Warning states (low stock, approaching limits)
- 🔵 **Blue shapes:** Database operations
- 🟣 **Purple shapes:** External system calls (future integrations)
- ⚪ **Gray shapes:** Background processes (session timeout check)

---

## User-Friendly Error Messages (Show in Flowcharts):

**Always include:**
1. ❌ **Error icon** (clear visual indicator)
2. **Specific error message** (what went wrong)
3. 💡 **Helpful tip** (how to fix it)
4. **Next action** (retry, cancel, or escalate)

**Examples:**

```
"❌ Invalid username or password"
"💡 TIP: Usernames are case-sensitive. Check Caps Lock."
"[Retry] or [Return to Main Menu]"

"❌ Insufficient stock! Available: 3 units"
"💡 TIP: Adjust quantity to 3 or remove item to continue"
"[Adjust to 3] [Remove Item] [Cancel]"

"❌ Database connection failed"
"💡 TIP: Check if XAMPP MySQL is running. Verify config.ini."
"[Retry Connection (3 attempts)] [Exit Application]"

"❌ Account locked due to 5 failed login attempts"
"💡 TIP: Contact your administrator to unlock your account"
"[Return to Main Menu]"
```

---

## Final Recommendation for Flowcharts:

✅ **Embed critical errors** in main process flows (authentication, validation, transactions)  
✅ **Create separate "Error Handling Module" flowchart** for global handlers  
✅ **Use color coding** (red for errors, green for success)  
✅ **Include helpful tips** with every error message  
✅ **Show recovery paths** (retry, cancel, escalate, safe state)

**This demonstrates robust system design suitable for academic review and production deployment!**
