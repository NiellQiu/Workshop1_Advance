# 📊 COMPLETE SYSTEM SCENARIOS & USER ROLE ACCESS
## Designer Retail Management System

**Document Version:** 2.0  
**Last Updated:** October 27, 2024  
**Purpose:** Complete reference for all system dashboards, functions, and user role access

---

## 📑 TABLE OF CONTENTS

1. [System Overview](#system-overview)
2. [User Roles & Hierarchy](#user-roles--hierarchy)
3. [Dashboard Comparison Matrix](#dashboard-comparison-matrix)
4. [Superadmin Dashboard & Scenarios](#superadmin-dashboard--scenarios)
5. [Admin Dashboard & Scenarios](#admin-dashboard--scenarios)
6. [Store Manager Dashboard & Scenarios](#store-manager-dashboard--scenarios)
7. [Sales Associate Dashboard & Scenarios](#sales-associate-dashboard--scenarios)
8. [Voucher Management System (NEW)](#voucher-management-system-new)
9. [Complete Role-Based Access Control](#complete-role-based-access-control)
10. [All System Scenarios](#all-system-scenarios)
11. [Process Flow Diagrams](#process-flow-diagrams)

---

## 📌 SYSTEM OVERVIEW

### **System Architecture**
```
┌─────────────────────────────────────────────────────┐
│      DESIGNER RETAIL MANAGEMENT SYSTEM              │
│                                                     │
│  ┌───────────┐  ┌──────────┐  ┌────────────────┐  │
│  │ Frontend  │  │ Business │  │   Database     │  │
│  │  (C++)    │←→│  Logic   │←→│    (MySQL)     │  │
│  └───────────┘  └──────────┘  └────────────────┘  │
│                                                     │
│  Features:                                          │
│  • 7 Core Modules                                   │
│  • 4 User Roles (RBAC)                              │
│  • 3 AI Features                                    │
│  • 118+ Functions                                   │
│  • 98% Automation                                   │
└─────────────────────────────────────────────────────┘
```

### **Core Modules**
1. 🔐 **Authentication & Security** (15 functions)
2. 👥 **User Management** (12 functions)
3. 👤 **Customer Management** (11 functions)
4. 📦 **Inventory Management** (18 functions)
5. 💰 **Sales Processing** (20 functions)
6. 📊 **Reporting & Analytics** (15 functions)
7. 🤖 **AI Features** (27 functions)
8. 🎫 **Voucher Management** (8 functions) **← NEW!**

**Total:** 126 Functions

---

## 👥 USER ROLES & HIERARCHY

### **Role Hierarchy**
```
                    ┌───────────────┐
                    │  SUPERADMIN   │
                    │  (Level 4)    │
                    └───────┬───────┘
                            │
                    ┌───────┴───────┐
                    │     ADMIN     │
                    │   (Level 3)   │
                    └───────┬───────┘
                            │
                ┌───────────┴───────────┐
                │                       │
        ┌───────┴────────┐    ┌────────┴────────┐
        │ STORE MANAGER  │    │ SALES ASSOCIATE │
        │   (Level 2)    │    │    (Level 1)    │
        └────────────────┘    └─────────────────┘
```

### **Role Capabilities**
```
Role               | Users | Access Level | Primary Functions
───────────────────|───────|──────────────|─────────────────────────
Superadmin         |   1   | Full System  | Everything + System Config
Admin              |  2+   | Management   | User + Inventory + Sales  
Store Manager      |  2+   | Operations   | Customers + Inventory + Reports
Sales Associate    |  7+   | Sales Floor  | Sales Processing + Products
```

### **Current System Users**
```
Total Users: 12
└─ Superadmin: 1
   └─ superadmin (System Administrator)
└─ Admin: 2
   └─ faris_admin (Faris Naqiuddin)
   └─ qusyairi_admin (Adam Qusyairi)
└─ Store Manager: 2
   └─ danil_manager (Muhammad Danil Ikhwan Abdullah) ⭐ Top Performer
   └─ john_manager (John Cloud) ⚠️ Lowest Performer
└─ Sales Associate: 7
   └─ bilqis_sales (Nur Bilqis binti Muhammad Faiz) ⭐ 2nd Top
   └─ jai_sales (Jai Jayhoo) ⚠️ 2nd Lowest
   └─ zahin_sales (Zahin Zafran)
   └─ afif_sales (Afif Irham)
   └─ amirul_sales (Daing Amirul)
   └─ zharif_sales (Adam Zharif)
   └─ haiqal_sales (Haiqal Hakimi)
```

---

## 📊 DASHBOARD COMPARISON MATRIX

### **Feature Availability by Role**

| Feature                    | Superadmin | Admin | Store Manager | Sales Associate |
|----------------------------|------------|-------|---------------|-----------------|
| **User Management**        | ✅ Full    | ✅ Full | ❌ None       | ❌ None         |
| **Customer Management**    | ✅ Full    | ✅ Full | ✅ Full       | ❌ View Only    |
| **Inventory Management**   | ✅ Full    | ✅ Full | ✅ Full       | ❌ View Only    |
| **Sales Processing**       | ✅ Full    | ✅ Full | ✅ View Only  | ✅ Full         |
| **Reports & Analytics**    | ✅ Full    | ✅ Full | ✅ Full       | ❌ None         |
| **Low Stock Alerts**       | ✅ View    | ✅ View | ✅ View       | ❌ None         |
| **AI Features**            | ✅ Full    | ✅ Full | ✅ Full       | ✅ Limited      |
| **Voucher Management**     | ✅ Full    | ✅ Full | ✅ Full       | ❌ Apply Only   |
| **Change Password**        | ✅ Yes     | ✅ Yes  | ✅ Yes        | ✅ Yes          |
| **System Configuration**   | ✅ Yes     | ❌ No   | ❌ No         | ❌ No           |

### **Menu Options Count**

| Role            | Menu Options |
|-----------------|--------------|
| Superadmin      | 9 options    |
| Admin           | 9 options    |
| Store Manager   | 8 options    |
| Sales Associate | 5 options    |

---

## 🔱 SUPERADMIN DASHBOARD & SCENARIOS

### **Dashboard Display**
```
========================================
    SUPERADMIN DASHBOARD
========================================
1. User Management
2. Customer Management
3. Inventory Management
4. Sales Processing
5. Reports
6. Low Stock Alerts
7. 🎫 Voucher Management (NEW!)
8. 🤖 AI Features
9. 🔑 Change My Password
0. Logout
========================================
```

### **Access Rights**
✅ **FULL SYSTEM ACCESS** - All features unlocked

---

### **SCENARIO 1: User Management**
**Menu Option:** 1

```
USER MANAGEMENT MENU
════════════════════════════════════════
1. View All Users
2. Add New User
3. Update User
4. Delete User
5. Reset User Password
6. 🔓 Activate/Deactivate User Account
7. 🔑 Unlock User Account (Clear Failed Logins)
0. Back to Dashboard
════════════════════════════════════════
```

#### **1.1 View All Users**
**What it does:** Displays all system users with details
