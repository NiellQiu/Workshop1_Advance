# SYSTEM FLOWCHARTS
## Designer Retail Management System

**Document Version:** 1.0  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)

---

## TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [System-Level Flowcharts](#2-system-level-flowcharts)
3. [Module-Level Flowcharts](#3-module-level-flowcharts)
4. [Process-Level Flowcharts](#4-process-level-flowcharts)
5. [Data Flow Diagrams](#5-data-flow-diagrams)

---

## 1. INTRODUCTION

### 1.1 Purpose

This document provides comprehensive flowcharts for all major processes in the Designer Retail Management System (DRMS). These flowcharts serve as visual documentation for:
- System architects and developers
- Quality assurance teams
- Business analysts
- End-user training

### 1.2 Flowchart Symbols

```
┌─────────┐
│  START  │  Terminal (Start/End)
└─────────┘

┌─────────────────┐
│    Process      │  Process/Action
└─────────────────┘

    ┌──────────────┐
   ╱                ╲  Decision (Yes/No)
  ╱   Condition?    ╲
 ╱                    ╲
└──────────────────────┘

┌──────────────────────┐
│   Input/Output       │  Data Input/Output
└──────────────────────┘

     │
     │  Flow Direction
     ▼

┌────────────────┐
│   Database     │  Database Operation
│   Operation    │
└────────────────┘

┌────────────────┐
│   Subprocess   │  Predefined Process
│   Call         │
└────────────────┘
```

---

## 2. SYSTEM-LEVEL FLOWCHARTS

### 2.1 Main System Flow

```
                    ┌───────────┐
                    │   START   │
                    └─────┬─────┘
                          │
                          ▼
                  ┌───────────────┐
                  │  Display      │
                  │  Login Screen │
                  └───────┬───────┘
                          │
                          ▼
                  ┌───────────────────┐
                  │ Enter Username    │
                  │ and Password      │
                  └─────────┬─────────┘
                            │
                            ▼
                    ╱───────────────╲
                   ╱  Valid          ╲      NO
                  ╱   Credentials?    ╲──────────┐
                 ╱                     ╲         │
                 ╲                     ╱         │
                  ╲                   ╱          │
                   ╲─────────────────╱           │
                            │ YES                │
                            │                    │
                            ▼                    ▼
                    ┌───────────────┐    ┌──────────────┐
                    │ Log Activity  │    │ Display Error│
                    └───────┬───────┘    │ Message      │
                            │            └──────┬───────┘
                            ▼                   │
                    ╱───────────────╲           │
                   ╱  Account        ╲   NO     │
                  ╱   Active?         ╲─────────┤
                 ╱                     ╲        │
                 ╲                     ╱        │
                  ╲                   ╱         │
                   ╲─────────────────╱          │
                            │ YES               │
                            │                   │
                            ▼                   │
                    ┌───────────────┐           │
                    │ Load User     │           │
                    │ Profile       │           │
                    └───────┬───────┘           │
                            │                   │
                            ▼                   │
                    ┌───────────────┐           │
                    │ Display       │           │
                    │ Role-Based    │           │
                    │ Main Menu     │           │
                    └───────┬───────┘           │
                            │                   │
                            ▼                   │
                    ╱───────────────╲           │
                   ╱  User Selects   ╲          │
                  ╱   Logout?         ╲         │
                 ╱                     ╲        │
                 ╲                     ╱        │
                  ╲        YES        ╱         │
                   ╲─────────┬───────╱          │
                             │                  │
                      NO     │                  │
              ┌──────────────┘                  │
              │                                 │
              ▼                                 │
      ┌───────────────┐                        │
      │ Execute       │                        │
      │ Selected      │                        │
      │ Function      │                        │
      └───────┬───────┘                        │
              │                                 │
              └─────────┐                       │
                        │                       │
                        ▼                       │
                ┌───────────────┐               │
                │ Log Activity  │               │
                └───────┬───────┘               │
                        │                       │
                        └───────────────────────┘
                                    │
                                    ▼
                            ┌───────────────┐
                            │  Log Logout   │
                            └───────┬───────┘
                                    │
                                    ▼
                            ┌───────────────┐
                            │     END       │
                            └───────────────┘
```

### 2.2 Role-Based Menu Access Flow

```
                        ┌───────────────┐
                        │   User        │
                        │   Logged In   │
                        └───────┬───────┘
                                │
                                ▼
                        ╱───────────────╲
                       ╱   User Role?    ╲
                      ╱                   ╲
                     ╱                     ╲
                    ╱                       ╲
                   │   Superadmin  Admin    │
                   │   Store Mgr   Sales    │
                   ╲                        ╱
                    ╲                      ╱
                     ╲                    ╱
                      ╲                  ╱
                       ╲────┬──┬──┬─────╱
                            │  │  │
       ┌────────────────────┘  │  └──────────────────┐
       │                       │                     │
       ▼                       ▼                     ▼
┌──────────────┐      ┌──────────────┐      ┌──────────────┐
│ Superadmin   │      │    Admin     │      │ Store Mgr    │
│ Menu         │      │    Menu      │      │ Menu         │
├──────────────┤      ├──────────────┤      ├──────────────┤
│• User Mgmt   │      │• User Mgmt   │      │• Sales       │
│• Sales       │      │• Sales       │      │• Inventory   │
│• Inventory   │      │• Inventory   │      │• Customers   │
│• Customers   │      │• Customers   │      │• Reports     │
│• Reports     │      │• Reports     │      │• AI Features │
│• AI Features │      │• AI Features │      │• Password    │
│• Settings    │      │• Settings    │      └──────────────┘
└──────────────┘      └──────────────┘              │
       │                      │                     │
       │                      │                     ▼
       │                      │              ┌──────────────┐
       │                      │              │ Sales Assoc  │
       │                      │              │ Menu         │
       │                      │              ├──────────────┤
       │                      │              │• Sales       │
       │                      │              │• Check Cust  │
       │                      │              │• AI Features │
       │                      │              │• Password    │
       │                      │              └──────────────┘
       │                      │                     │
       └──────────────────────┴─────────────────────┘
                              │
                              ▼
                      ┌───────────────┐
                      │ Execute       │
                      │ Authorized    │
                      │ Function      │
                      └───────────────┘
```

---

## 3. MODULE-LEVEL FLOWCHARTS

### 3.1 User Authentication Flow

```
                        ┌───────────┐
                        │   START   │
                        └─────┬─────┘
                              │
                              ▼
                      ┌───────────────┐
                      │ Input         │
                      │ Username &    │
                      │ Password      │
                      └───────┬───────┘
                              │
                              ▼
                      ┌───────────────────┐
                      │ Hash Password     │
                      │ (SHA-256)         │
                      └─────────┬─────────┘
                                │
                                ▼
                    ┌─────────────────────────┐
                    │ Query Database:         │
                    │ SELECT * FROM users     │
                    │ WHERE username = ?      │
                    └──────────┬──────────────┘
                               │
                               ▼
                       ╱───────────────╲
                      ╱  User Exists?   ╲   NO
                     ╱                   ╲────────┐
                    ╱                     ╲       │
                    ╲                     ╱       │
                     ╲                   ╱        │
                      ╲─────────────────╱         │
                               │ YES              │
                               │                  ▼
                               ▼          ┌───────────────┐
                       ╱───────────────╲  │ Log Failed    │
                      ╱  Password Hash  ╲ │ Attempt       │
                     ╱   Matches?        ╲│               │
                    ╱                     ╲└───────┬───────┘
                    ╲          NO         ╱        │
                     ╲───────┬───────────╱         │
                             │                     │
                      YES    │                     ▼
              ┌──────────────┘         ┌───────────────────┐
              │                        │ Increment Failed  │
              ▼                        │ Login Counter     │
     ╱───────────────╲                └─────────┬─────────┘
    ╱  Account        ╲                         │
   ╱   Active?         ╲   NO                   ▼
  ╱                     ╲──────────┐    ╱───────────────╲
  ╲                     ╱           │   ╱  Failed        ╲
   ╲                   ╱            │  ╱   Attempts >= 5? ╲  YES
    ╲─────────────────╱             │ ╱                    ╲────┐
             │ YES                  │ ╲                    ╱    │
             │                      │  ╲                  ╱     │
             ▼                      │   ╲────────────────╱      │
    ╱───────────────╲               │            │ NO           │
   ╱  Failed         ╲              │            │              │
  ╱   Attempts < 5?   ╲  NO         │            └──────────────┤
 ╱                     ╲─────────────┤                           │
 ╲                     ╱             │                           │
  ╲         YES       ╱              │                           ▼
   ╲───────┬─────────╱               │                  ┌───────────────┐
           │                         │                  │ Lock Account  │
           ▼                         │                  └───────┬───────┘
  ┌─────────────────┐                │                          │
  │ Create Session  │                │                          │
  │ Object          │                │                          │
  └────────┬────────┘                │                          │
           │                         │                          │
           ▼                         │                          │
  ┌─────────────────┐                │                          │
  │ Log Successful  │                │                          │
  │ Login           │                │                          │
  └────────┬────────┘                │                          │
           │                         │                          │
           ▼                         │                          │
  ┌─────────────────┐                │                          │
  │ Update          │                │                          │
  │ last_login      │                │                          │
  └────────┬────────┘                │                          │
           │                         │                          │
           ▼                         ▼                          ▼
  ┌─────────────────┐        ┌──────────────┐        ┌────────────────┐
  │ Return          │        │ Display      │        │ Display        │
  │ User Object     │        │ "Account     │        │ "Account       │
  │                 │        │ Inactive"    │        │ Locked"        │
  └────────┬────────┘        └──────┬───────┘        └────────┬───────┘
           │                        │                          │
           │                        │                          │
           └────────────────────────┴──────────────────────────┘
                                    │
                                    ▼
                            ┌───────────────┐
                            │     END       │
                            └───────────────┘
```

### 3.2 Sales Transaction Flow

```
                        ┌───────────┐
                        │   START   │
                        │ (Sales)   │
                        └─────┬─────┘
                              │
                              ▼
                      ┌───────────────┐
                      │ Create New    │
                      │ Cart          │
                      └───────┬───────┘
                              │
                              ▼
                      ╱───────────────╲
                     ╱  Add Item to    ╲  YES
                    ╱   Cart?           ╲─────────┐
                   ╱                     ╲        │
                   ╲                     ╱        │
                    ╲                   ╱         │
                     ╲─────────────────╱          │
                              │ NO                │
                              │                   ▼
                              │           ┌───────────────┐
                              │           │ Scan Barcode  │
                              │           │ or Enter ID   │
                              │           └───────┬───────┘
                              │                   │
                              │                   ▼
                              │       ┌─────────────────────┐
                              │       │ Query Database:     │
                              │       │ SELECT * FROM       │
                              │       │ products WHERE      │
                              │       │ barcode = ?         │
                              │       └──────────┬──────────┘
                              │                  │
                              │                  ▼
                              │          ╱───────────────╲
                              │         ╱  Product        ╲  NO
                              │        ╱   Found?          ╲────┐
                              │       ╱                     ╲   │
                              │       ╲                     ╱   │
                              │        ╲                   ╱    │
                              │         ╲─────────────────╱     │
                              │                  │ YES          │
                              │                  │              ▼
                              │                  ▼      ┌───────────────┐
                              │          ╱───────────────╲│ Display     │
                              │         ╱  Sufficient     ╲│ Error:      │
                              │        ╱   Stock?          ╲│ "Not Found" │
                              │       ╱                     ╲└─────┬──────┘
                              │       ╲          NO         ╱      │
                              │        ╲───────┬───────────╱       │
                              │                │                   │
                              │         YES    │                   │
                              │   ┌────────────┘                   │
                              │   │                                │
                              │   ▼                                │
                              │ ┌─────────────────┐               │
                              │ │ Enter Quantity  │               │
                              │ └────────┬────────┘               │
                              │          │                         │
                              │          ▼                         │
                              │ ┌─────────────────┐               │
                              │ │ Add to Cart     │               │
                              │ │ • Calculate     │               │
                              │ │   Subtotal      │               │
                              │ └────────┬────────┘               │
                              │          │                         │
                              │          └─────────────────────────┘
                              │
                              ▼
                      ╱───────────────╲
                     ╱  Checkout?      ╲  NO
                    ╱                   ╲──────┐
                   ╱                     ╲     │
                   ╲                     ╱     │
                    ╲         YES      ╱      │
                     ╲───────┬─────────╱       │
                             │                 │
                             │                 └─────┐
                             │                       │
                             ▼                       │
                     ┌───────────────┐               │
                     │ Customer      │               │
                     │ Selection     │               │
                     ├───────────────┤               │
                     │1. Existing    │               │
                     │2. New         │               │
                     │3. Walk-in     │               │
                     └───────┬───────┘               │
                             │                       │
                             ▼                       │
                     ╱───────────────╲               │
                    ╱  Customer       ╲              │
                   ╱   Type?           ╲             │
                  ╱                     ╲            │
                 │ Exist  New  Walk-in  │           │
                 ╲                      ╱            │
                  ╲                    ╱             │
                   ╲──┬────┬────┬─────╱              │
                      │    │    │                    │
        ┌─────────────┘    │    └─────────────┐      │
        │                  │                  │      │
        ▼                  ▼                  ▼      │
 ┌─────────────┐    ┌─────────────┐   ┌──────────┐  │
 │ Search &    │    │ Quick Add   │   │ Set      │  │
 │ Select      │    │ Customer    │   │ customer │  │
 │ Customer    │    │             │   │ = NULL   │  │
 └──────┬──────┘    └──────┬──────┘   └────┬─────┘  │
        │                  │                │        │
        │                  │                │        │
        └──────────────────┴────────────────┘        │
                           │                         │
                           ▼                         │
                   ┌───────────────┐                 │
                   │ Calculate     │                 │
                   │ • Subtotal    │                 │
                   │ • Tax (8%)    │                 │
                   └───────┬───────┘                 │
                           │                         │
                           ▼                         │
                   ╱───────────────╲                 │
                  ╱  Apply          ╲  YES           │
                 ╱   Discount?       ╲──────┐        │
                ╱                     ╲     │        │
                ╲                     ╱     │        │
                 ╲         NO        ╱      │        │
                  ╲─────────────────╱       │        │
                           │                │        │
                           │                ▼        │
                           │        ┌───────────────┐│
                           │        │ Enter Discount││
                           │        │ Type & Value  ││
                           │        └───────┬───────┘│
                           │                │        │
                           │                ▼        │
                           │        ┌───────────────┐│
                           │        │ Recalculate   ││
                           │        │ Total         ││
                           │        └───────┬───────┘│
                           │                │        │
                           └────────────────┘        │
                                    │                │
                                    ▼                │
                            ┌───────────────┐        │
                            │ Calculate     │        │
                            │ Loyalty Pts   │        │
                            │ (1 pt = $1)   │        │
                            └───────┬───────┘        │
                                    │                │
                                    ▼                │
                            ┌───────────────┐        │
                            │ Select        │        │
                            │ Payment Method│        │
                            └───────┬───────┘        │
                                    │                │
                                    ▼                │
                            ┌───────────────────┐    │
                            │ Process Payment   │    │
                            │ • Card            │    │
                            │ • Cash            │    │
                            │ • Mobile          │    │
                            │ • Check           │    │
                            └─────────┬─────────┘    │
                                      │              │
                                      ▼              │
                          ┌──────────────────────┐   │
                          │ INSERT INTO sales    │   │
                          │ • customer_id        │   │
                          │ • total_amount       │   │
                          │ • loyalty_points     │   │
                          └───────────┬──────────┘   │
                                      │              │
                                      ▼              │
                          ┌──────────────────────┐   │
                          │ INSERT INTO          │   │
                          │ sale_items           │   │
                          │ (for each item)      │   │
                          └───────────┬──────────┘   │
                                      │              │
                                      ▼              │
                          ┌──────────────────────┐   │
                          │ TRIGGER FIRES:       │   │
                          │ Update customer      │   │
                          │ • total_purchases    │   │
                          │ • loyalty_points     │   │
                          │ • segment            │   │
                          └───────────┬──────────┘   │
                                      │              │
                                      ▼              │
                          ┌──────────────────────┐   │
                          │ UPDATE products      │   │
                          │ SET stock_quantity   │   │
                          │ = stock - qty        │   │
                          └───────────┬──────────┘   │
                                      │              │
                                      ▼              │
                          ┌──────────────────────┐   │
                          │ Print Receipt        │   │
                          │ • Sale number        │   │
                          │ • Items              │   │
                          │ • Totals             │   │
                          │ • Points earned      │   │
                          └───────────┬──────────┘   │
                                      │              │
                                      ▼              │
                              ┌───────────────┐      │
                              │ Clear Cart    │      │
                              └───────┬───────┘      │
                                      │              │
                                      └──────────────┘
                                      │
                                      ▼
                              ┌───────────────┐
                              │     END       │
                              └───────────────┘
```

### 3.3 Customer Management Flow

```
                        ┌───────────┐
                        │   START   │
                        │ (Customer)│
                        └─────┬─────┘
                              │
                              ▼
                      ╱───────────────╲
                     ╱  Operation?     ╲
                    ╱                   ╲
                   │ Add Search Update  │
                   │     Delete         │
                   ╲                   ╱
                    ╲                 ╱
                     ╲───┬───┬───┬───╱
                         │   │   │
        ┌────────────────┘   │   └──────────────┐
        │                    │                  │
        ▼                    ▼                  ▼
┌───────────────┐    ┌───────────────┐  ┌──────────────┐
│ ADD CUSTOMER  │    │ SEARCH        │  │ UPDATE       │
└───────┬───────┘    │ CUSTOMER      │  │ CUSTOMER     │
        │            └───────┬───────┘  └──────┬───────┘
        │                    │                  │
        ▼                    │                  │
┌───────────────┐            │                  │
│ Input:        │            │                  │
│ • Name        │            │                  │
│ • Email       │            │                  │
│ • Phone       │            │                  │
└───────┬───────┘            │                  │
        │                    │                  │
        ▼                    │                  │
┌───────────────────┐        │                  │
│ Validate Email    │        │                  │
└─────────┬─────────┘        │                  │
          │                  │                  │
          ▼                  │                  │
  ╱───────────────╲          │                  │
 ╱  Email Valid &  ╲  NO     │                  │
╱   Not Duplicate?  ╲────────┤                  │
╲                   ╱        │                  │
 ╲                 ╱         │                  │
  ╲───────────────╱          │                  │
          │ YES              │                  │
          │                  │                  │
          ▼                  │                  │
┌──────────────────┐         │                  │
│ INSERT INTO      │         │                  │
│ customers (...)  │         │                  │
│ VALUES (...)     │         │                  │
└────────┬─────────┘         │                  │
         │                   │                  │
         ▼                   ▼                  ▼
┌──────────────────┐ ┌──────────────┐  ┌──────────────┐
│ Set segment =    │ │ Input Search │  │ Select       │
│ 'New'            │ │ Term         │  │ Customer ID  │
└────────┬─────────┘ └──────┬───────┘  └──────┬───────┘
         │                  │                  │
         │                  ▼                  │
         │          ┌──────────────┐           │
         │          │ SELECT * FROM│           │
         │          │ customers    │           │
         │          │ WHERE name   │           │
         │          │ LIKE ? OR... │           │
         │          └──────┬───────┘           │
         │                 │                   │
         │                 ▼                   │
         │         ╱───────────────╲           │
         │        ╱  Customers      ╲  NO      │
         │       ╱   Found?          ╲─────────┤
         │      ╱                     ╲        │
         │      ╲                     ╱        │
         │       ╲         YES       ╱         │
         │        ╲─────────────────╱          │
         │                 │                   │
         │                 ▼                   ▼
         │         ┌──────────────┐    ┌──────────────┐
         │         │ Display:     │    │ Input New:   │
         │         │ • Name       │    │ • Name       │
         │         │ • Email      │    │ • Email      │
         │         │ • Segment    │    │ • Phone      │
         │         │ • Points     │    └──────┬───────┘
         │         │ • Total Spent│           │
         │         └──────────────┘           ▼
         │                                ┌──────────────┐
         │                                │ UPDATE       │
         │                                │ customers... │
         │                                └──────┬───────┘
         │                                       │
         └───────────────────────────────────────┘
                              │
                              ▼
                      ┌───────────────┐
                      │ Display       │
                      │ Success       │
                      └───────┬───────┘
                              │
                              ▼
                      ┌───────────────┐
                      │     END       │
                      └───────────────┘
```

### 3.4 Inventory Management Flow

```
                        ┌───────────┐
                        │   START   │
                        │(Inventory)│
                        └─────┬─────┘
                              │
                              ▼
                      ╱───────────────╲
                     ╱  Operation?     ╲
                    ╱                   ╲
                   │ Add Update Restock │
                   │  View  Alert       │
                   ╲                   ╱
                    ╲                 ╱
                     ╲───┬───┬───┬───╱
                         │   │   │
        ┌────────────────┘   │   └──────────────┐
        │                    │                  │
        ▼                    ▼                  ▼
┌───────────────┐    ┌───────────────┐  ┌──────────────┐
│ ADD PRODUCT   │    │ UPDATE STOCK  │  │ VIEW LOW     │
└───────┬───────┘    │               │  │ STOCK        │
        │            └───────┬───────┘  └──────┬───────┘
        │                    │                  │
        ▼                    │                  │
┌───────────────┐            │                  │
│ Input Product │            │                  │
│ Details:      │            │                  │
│ • Barcode     │            │                  │
│ • Name        │            │                  │
│ • Category    │            │                  │
│ • Price       │            │                  │
│ • Cost        │            │                  │
│ • Stock Qty   │            │                  │
│ • Reorder Lvl │            │                  │
└───────┬───────┘            │                  │
        │                    │                  │
        ▼                    │                  │
┌──────────────────┐         │                  │
│ Validate Barcode │         │                  │
│ (Not Duplicate)  │         │                  │
└─────────┬────────┘         │                  │
          │                  │                  │
          ▼                  │                  │
  ╱───────────────╲          │                  │
 ╱  Valid Data?    ╲  NO     │                  │
╱                   ╲────────┤                  │
╲                   ╱        │                  │
 ╲                 ╱         │                  │
  ╲───────────────╱          │                  │
          │ YES              │                  │
          │                  │                  │
          ▼                  ▼                  ▼
┌──────────────────┐ ┌──────────────┐  ┌──────────────┐
│ INSERT INTO      │ │ Select       │  │ SELECT *     │
│ products (...)   │ │ Product ID   │  │ FROM products│
│ VALUES (...)     │ └──────┬───────┘  │ WHERE stock  │
└────────┬─────────┘        │          │ < reorder_lvl│
         │                  │          └──────┬───────┘
         │                  ▼                 │
         │          ┌──────────────┐          │
         │          │ Input        │          │
         │          │ Transaction: │          │
         │          │ • RESTOCK    │          │
         │          │ • ADJUSTMENT │          │
         │          │ • AUDIT      │          │
         │          └──────┬───────┘          │
         │                 │                  │
         │                 ▼                  │
         │         ┌──────────────┐           │
         │         │ Input New    │           │
         │         │ Quantity     │           │
         │         └──────┬───────┘           │
         │                │                   │
         │                ▼                   │
         │        ┌──────────────┐            │
         │        │ UPDATE       │            │
         │        │ products SET │            │
         │        │ stock = ?    │            │
         │        └──────┬───────┘            │
         │               │                    │
         │               ▼                    │
         │       ┌──────────────────┐         │
         │       │ INSERT INTO      │         │
         │       │ inventory_tx     │         │
         │       │ (Log Transaction)│         │
         │       └──────┬───────────┘         │
         │              │                     │
         │              │                     ▼
         │              │             ┌──────────────┐
         │              │             │ Display:     │
         │              │             │ • Product    │
         │              │             │ • Current    │
         │              │             │ • Reorder    │
         │              │             │ • Status     │
         │              │             └──────────────┘
         │              │
         └──────────────┘
                  │
                  ▼
          ┌───────────────┐
          │ Check If      │
          │ stock <       │
          │ reorder_level │
          └───────┬───────┘
                  │
                  ▼
          ╱───────────────╲
         ╱  Below          ╲  YES
        ╱   Reorder?        ╲──────┐
       ╱                     ╲     │
       ╲                     ╱     │
        ╲         NO        ╱      │
         ╲─────────────────╱       │
                  │                │
                  │                ▼
                  │        ┌───────────────┐
                  │        │ Display Alert:│
                  │        │ "LOW STOCK"   │
                  │        └───────┬───────┘
                  │                │
                  └────────────────┘
                           │
                           ▼
                   ┌───────────────┐
                   │     END       │
                   └───────────────┘
```

---

## 4. PROCESS-LEVEL FLOWCHARTS

### 4.1 Automatic Customer Segmentation Process

```
                    ┌───────────────┐
                    │ TRIGGER:      │
                    │ After Sale    │
                    │ Insert        │
                    └───────┬───────┘
                            │
                            ▼
                    ╱───────────────╲
                   ╱  customer_id    ╲  NULL
                  ╱   NOT NULL?       ╲────────┐
                 ╱                     ╲       │
                 ╲                     ╱       │
                  ╲         YES       ╱        │
                   ╲─────────────────╱         │
                            │                  │
                            ▼                  │
                ┌──────────────────────┐       │
                │ Calculate:           │       │
                │ total_purchases =    │       │
                │ SUM(total_amount)    │       │
                │ FROM sales           │       │
                │ WHERE customer_id=?  │       │
                └───────────┬──────────┘       │
                            │                  │
                            ▼                  │
                ┌──────────────────────┐       │
                │ UPDATE customers     │       │
                │ SET total_purchases, │       │
                │ last_purchase_date   │       │
                └───────────┬──────────┘       │
                            │                  │
                            ▼                  │
                ┌──────────────────────┐       │
                │ CALL PROCEDURE:      │       │
                │ auto_update_segment()│       │
                └───────────┬──────────┘       │
                            │                  │
                            ▼                  │
                    ╱───────────────╲          │
                   ╱  total >= 20000 ╲  YES    │
                  ╱                   ╲────────┤
                 ╱                     ╲       │
                 ╲                     ╱       │
                  ╲         NO        ╱        │
                   ╲─────────────────╱         │
                            │                  │
                            ▼                  ▼
                    ╱───────────────╲  ┌──────────────┐
                   ╱  total >= 5000  ╲ │ SET segment  │
                  ╱                   ╲│ = 'VIP'      │
                 ╱          YES        ╲└──────┬──────┘
                 ╲───────────┬─────────╱       │
                  ╲          │        ╱        │
                   ╲    NO   ▼       ╱         │
                    ╲────────┬───────╱          │
                             │                  │
                             ▼                  ▼
                     ╱───────────────╲  ┌──────────────┐
                    ╱  total >= 500   ╲ │ SET segment  │
                   ╱                   ╲│ = 'Premium'  │
                  ╱          YES        ╲└──────┬──────┘
                  ╲───────────┬─────────╱       │
                   ╲          │        ╱        │
                    ╲    NO   ▼       ╱         │
                     ╲────────┬───────╱          │
                              │                  │
                              ▼                  │
                      ┌──────────────┐           │
                      │ SET segment  │           │
                      │ = 'Regular'  │           │
                      │ (if >=500)   │           │
                      │ OR 'New'     │           │
                      │ (if <500)    │           │
                      └──────┬───────┘           │
                             │                   │
                             └───────────────────┘
                                     │
                                     ▼
                         ┌──────────────────────┐
                         │ Generate Auto Remark:│
                         │ "VIP Customer -      │
                         │  Priority service"   │
                         │ OR                   │
                         │ "Premium Customer -  │
                         │  Exclusive previews" │
                         │ OR                   │
                         │ "Regular Customer -  │
                         │  Loyalty member"     │
                         └───────────┬──────────┘
                                     │
                                     ▼
                         ┌──────────────────────┐
                         │ UPDATE customers     │
                         │ SET customer_segment,│
                         │ remarks              │
                         └───────────┬──────────┘
                                     │
                                     ▼
                             ┌───────────────┐
                             │     END       │
                             └───────────────┘
```

### 4.2 Password Change Process

```
                        ┌───────────┐
                        │   START   │
                        └─────┬─────┘
                              │
                              ▼
                      ┌───────────────┐
                      │ Display       │
                      │ Requirements: │
                      │ • 8+ chars    │
                      │ • Uppercase   │
                      │ • Lowercase   │
                      │ • Number      │
                      │ • Special     │
                      └───────┬───────┘
                              │
                              ▼
                      ┌───────────────┐
                      │ Input Current │
                      │ Password      │
                      └───────┬───────┘
                              │
                              ▼
                      ┌───────────────────┐
                      │ SELECT            │
                      │ password_hash     │
                      │ FROM users        │
                      │ WHERE user_id = ? │
                      └─────────┬─────────┘
                                │
                                ▼
                        ╱───────────────╲
                       ╱  Current Pwd    ╲  NO
                      ╱   Matches?        ╲────────┐
                     ╱                     ╲       │
                     ╲                     ╱       │
                      ╲         YES       ╱        │
                       ╲─────────────────╱         │
                                │                  │
                                ▼                  ▼
                        ┌───────────────┐  ┌──────────────┐
                        │ Input New     │  │ Display:     │
                        │ Password      │  │ "Current pwd │
                        └───────┬───────┘  │  incorrect"  │
                                │          └──────┬───────┘
                                ▼                 │
                        ┌───────────────┐         │
                        │ Input Confirm │         │
                        │ Password      │         │
                        └───────┬───────┘         │
                                │                 │
                                ▼                 │
                        ╱───────────────╲         │
                       ╱  Passwords      ╲  NO    │
                      ╱   Match?          ╲───────┤
                     ╱                     ╲      │
                     ╲                     ╱      │
                      ╲         YES       ╱       │
                       ╲─────────────────╱        │
                                │                 │
                                ▼                 │
                        ╱───────────────╲         │
                       ╱  Meets          ╲  NO    │
                      ╱   Requirements?   ╲───────┤
                     ╱                     ╲      │
                     ╲                     ╱      │
                      ╲         YES       ╱       │
                       ╲─────────────────╱        │
                                │                 │
                                ▼                 │
                        ╱───────────────╲         │
                       ╱  Different      ╲  NO    │
                      ╱   from Current?   ╲───────┤
                     ╱                     ╲      │
                     ╲                     ╱      │
                      ╲         YES       ╱       │
                       ╲─────────────────╱        │
                                │                 │
                                ▼                 │
                    ┌──────────────────────┐      │
                    │ Hash New Password    │      │
                    │ (SHA-256)            │      │
                    └───────────┬──────────┘      │
                                │                 │
                                ▼                 │
                    ┌──────────────────────┐      │
                    │ UPDATE users         │      │
                    │ SET password_hash=?  │      │
                    │ WHERE user_id = ?    │      │
                    └───────────┬──────────┘      │
                                │                 │
                                ▼                 │
                    ┌──────────────────────┐      │
                    │ Log Activity:        │      │
                    │ "Password changed"   │      │
                    └───────────┬──────────┘      │
                                │                 │
                                ▼                 │
                        ┌───────────────┐         │
                        │ Display       │         │
                        │ "Success!"    │         │
                        └───────┬───────┘         │
                                │                 │
                                └─────────────────┘
                                        │
                                        ▼
                                ┌───────────────┐
                                │     END       │
                                └───────────────┘
```

---

## 5. DATA FLOW DIAGRAMS

### 5.1 Level 0: Context Diagram

```
┌────────────┐                                    ┌────────────┐
│            │    Login Credentials               │            │
│  Staff     ├──────────────────────────────────► │            │
│  Users     │                                    │            │
│            │◄──────────────────────────────────┤│            │
│            │    Access & Menus                  │            │
└────────────┘                                    │            │
                                                  │            │
┌────────────┐                                    │            │
│            │    Product Search, Qty             │   DESIGNER │
│  Sales     ├──────────────────────────────────► │   RETAIL   │
│  Associate │                                    │ MANAGEMENT │
│            │◄──────────────────────────────────┤│   SYSTEM   │
│            │    Receipt, Confirmation           │            │
└────────────┘                                    │            │
                                                  │            │
┌────────────┐                                    │            │
│            │    Reports Request                 │            │
│  Store     ├──────────────────────────────────► │            │
│  Manager   │                                    │            │
│            │◄──────────────────────────────────┤│            │
│            │    Reports, Analytics              │            │
└────────────┘                                    │            │
                                                  │            │
┌────────────┐                                    │            │
│            │    Product Info, Stock             │            │
│  Inventory ├──────────────────────────────────► │            │
│  Staff     │                                    │            │
│            │◄──────────────────────────────────┤│            │
│            │    Stock Alerts, Updates           │            │
└────────────┘                                    │            │
                                                  │            │
                                                  │            │
                                                  └─────┬──────┘
                                                        │
                                                        │ Store/Retrieve
                                                        │
                                                        ▼
                                                  ┌────────────┐
                                                  │   MySQL    │
                                                  │  Database  │
                                                  └────────────┘
```

### 5.2 Level 1: Process Breakdown

```
┌─────────────────────────────────────────────────────────────┐
│                  LEVEL 1 DATA FLOW DIAGRAM                  │
└─────────────────────────────────────────────────────────────┘

 [User]
    │
    │ Login
    ▼
╔═══════════════╗      User Data      ┌───────────┐
║  1.0          ║◄─────────────────────┤  Users    │
║  Authenticate ║                      │  Table    │
║  & Authorize  ║─────────────────────►└───────────┘
╚═══════┬═══════╝      Activity Log
        │
        │ User Object
        ▼
╔═══════════════╗
║  2.0          ║      Product      ┌───────────┐
║  Sales        ║◄──────────────────┤ Products  │
║  Processing   ║                   │ Table     │
╚═══════┬═══════╝                   └───────────┘
        │
        │ Sale Data
        ▼
╔═══════════════╗      Sale Info    ┌───────────┐
║  3.0          ║──────────────────►│  Sales    │
║  Transaction  ║                   │  Table    │
║  Recording    ║◄──────────────────└───────────┘
╚═══════┬═══════╝      Sale Items
        │
        │ Customer ID
        ▼
╔═══════════════╗      Customer     ┌───────────┐
║  4.0          ║◄──────────────────┤ Customers │
║  Customer     ║      Data         │ Table     │
║  Management   ║──────────────────►└───────────┘
╚═══════┬═══════╝      Updates
        │
        │ Stock Changes
        ▼
╔═══════════════╗      Inventory    ┌───────────┐
║  5.0          ║◄──────────────────┤ Inventory │
║  Inventory    ║      Data         │ Tables    │
║  Control      ║──────────────────►└───────────┘
╚═══════┬═══════╝      Updates
        │
        │ Data Request
        ▼
╔═══════════════╗      Historical   ┌───────────┐
║  6.0          ║◄──────────────────┤    All    │
║  Reporting &  ║      Data         │  Tables   │
║  Analytics    ║──────────────────►└───────────┘
╚═══════════════╝      Reports
```

---

## APPENDICES

### Appendix A: Flowchart Conventions

**Arrow Types:**
- `→` : Data flow
- `▼` : Vertical flow
- `├─►` : Branch flow
- `◄─┤` : Return flow

**Decision Criteria:**
- YES/NO decisions must have both paths
- All loops must have exit conditions
- Error paths must lead to recovery or end

### Appendix B: Process Summary Table

| Process ID | Process Name | Complexity | Avg Time |
|-----------|--------------|------------|----------|
| P-001 | User Login | Low | <2 sec |
| P-002 | Sales Transaction | Medium | <30 sec |
| P-003 | Customer Management | Low | <5 sec |
| P-004 | Inventory Update | Low | <3 sec |
| P-005 | Report Generation | High | <10 sec |
| P-006 | AI Analysis | High | <15 sec |
| P-007 | Password Change | Low | <5 sec |
| P-008 | Auto-Segmentation | Medium | <1 sec |

---

**END OF DOCUMENT**
