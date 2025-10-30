# 📊 DATABASE IMPORT ORDER - QUICK REFERENCE

**IMPORTANT:** Import in this EXACT order!

---

## ✅ **IMPORT ORDER (5 Files):**

### **1. database_schema.sql** ⭐ FIRST!
- **Creates:** 15 tables, default users, categories
- **Time:** ~10 seconds
- **Result:** 15 tables, 1 user (superadmin), 5 categories

---

### **2. ai_dataset_dior.sql**
- **Adds:** 60 Dior products + 120 customers
- **Time:** ~20-30 seconds
- **Result:** 60 products, 120 customers

---

### **3. ai_dataset_employees_updated.sql**
- **Adds:** 11 employees with credentials
- **Time:** ~5 seconds
- **Result:** 12 users total (1 + 11)

---

### **4. ai_transactions_realistic_performance.sql**
- **Adds:** ~6,240 sales transactions + 5 AI views
- **Time:** ⏳ **30-90 seconds** (BE PATIENT!)
- **Result:** 6,240 sales, 5 AI views

---

### **5. database_customer_management_update.sql** ⭐ LAST!
- **Adds:** Trigger + Stored Procedure + Loyalty Points System
- **Time:** ~5 seconds
- **Result:** 1 trigger, 1 procedure, remarks column populated

---

## 📋 **Simple Steps:**

1. Open phpMyAdmin
2. Select `designer_retail_db` database
3. Click "Import" tab
4. Import files **1 → 2 → 3 → 4 → 5** in order
5. Done! ✅

---

## ⚠️ **CRITICAL:**

- ✅ **DO** import in this exact order
- ✅ **DO** wait for each file to finish before importing next
- ✅ **DO** be patient with file #4 (takes 30-90 seconds)
- ❌ **DON'T** skip any files
- ❌ **DON'T** import out of order
- ❌ **DON'T** refresh browser during import

---

## ✅ **After All 5 Files Imported:**

**Your database should have:**
- 15 tables ✅
- 12 users ✅
- 120 customers ✅
- 60 products ✅
- ~6,240 sales ✅
- 5 AI views ✅
- 1 trigger ✅
- 1 stored procedure ✅

**Now your system is ready to run!** 🚀
