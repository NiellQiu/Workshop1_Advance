# 🧪 SYSTEM TESTING INSTRUCTIONS

## How to Test Your System

### **Step 1: Import Database**
1. Import files 01-05 (core database)
2. Import files 07-11 (realistic data)
3. Wait for all imports to complete successfully

---

### **Step 2: Run Testing SQL**
1. Open phpMyAdmin
2. Select database: `designer_retail_db`
3. Go to **SQL** tab
4. Open file: `FINAL_SYSTEM_TESTING.sql`
5. Click **Go** to execute

---

### **Step 3: Review Test Results**

The testing file will run 12 comprehensive tests:

#### **TEST 1: Employee Performance Rankings** 🏆
**What it tests:** Staff sales performance, revenue generation  
**Expected result:**  
- 🥇 **Danil** (TOP PERFORMER) - ~1,100 sales
- 🥈 **Bilqis** (2ND TOP) - ~900 sales  
- **Faris/Haiqal** (HIGH) - ~730 sales each
- Others in descending order

**Bug indicators:**
- ❌ All staff have same sales count
- ❌ No sales for any staff
- ❌ Sales count is 0

---

#### **TEST 2: Customer Segmentation** 👥
**What it tests:** Customer classification accuracy  
**Expected result:**  
- Mix of VIP, Premium, Regular, New customers
- NOT all customers are VIP
- Segments match spend levels

**Bug indicators:**
- ❌ ALL customers are VIP
- ❌ All customers in one segment
- ❌ Avg spending doesn't match segment

---

#### **TEST 3: Sales Timeline** 📊
**What it tests:** Daily sales volume over 3 months  
**Expected result:**  
- Aug 2025: ~2,080 sales
- Sep 2025: ~2,080 sales  
- Oct 2025: ~2,080 sales
- Total: 6,240 sales

**Bug indicators:**
- ❌ Sales in wrong months
- ❌ Uneven distribution (e.g., 5000 in one month, 500 in another)
- ❌ Total ≠ 6,240

---

#### **TEST 4: Payment Methods** 💳
**What it tests:** Payment variety distribution  
**Expected result:**  
- CARD: ~50% (3,120 sales)
- CASH: ~30% (1,872 sales)
- MOBILE: ~15% (936 sales)
- BANK_TRANSFER: ~5% (312 sales)

**Bug indicators:**
- ❌ Only one payment method used
- ❌ All sales use CARD or CASH only
- ❌ Distribution very uneven

---

#### **TEST 5: Inventory Transactions** 📦
**What it tests:** Stock management accuracy  
**Expected result:**  
- RESTOCK: 73 transactions (ALL positive quantities)
- ADJUSTMENT: 10 transactions (mixed pos/neg)
- NO negative RESTOCK quantities

**Bug indicators:**
- ❌ RESTOCK has negative quantities
- ❌ Too many negative transactions (80%+)
- ❌ No RESTOCK transactions

---

#### **TEST 6: Purchase Orders** 🛒
**What it tests:** PO tracking and inventory link  
**Expected result:**  
- 33 total POs
- 31 RECEIVED, 1 APPROVED, 1 PENDING
- $3.3M total procurement
- More inventory transactions than POs (multiple items per PO)

**Bug indicators:**
- ❌ PO count ≠ 33
- ❌ No link between POs and inventory
- ❌ All POs same status

---

#### **TEST 7: Loyalty Points** ⭐
**What it tests:** Points calculation accuracy  
**Expected result:**  
- Sales points = Loyalty_points table = Customers table
- All three sources match (~6,240 points total)

**Bug indicators:**
- ❌ Three sources don't match
- ❌ loyalty_points table empty
- ❌ Customers have 0 points

---

#### **TEST 8: Coupon Usage** 🎟️
**What it tests:** Coupon effectiveness  
**Expected result:**  
- 17 coupons total
- 3,659 total uses
- 50-70% usage rate (industry standard)
- Top coupons: WEEKEND25, LOYAL50, SEPT25

**Bug indicators:**
- ❌ All coupons have 0 uses
- ❌ Usage rate < 10% or > 90%
- ❌ Only 1-2 coupons used

---

#### **TEST 9: Login Security** 🔐
**What it tests:** Login patterns & security  
**Expected result:**  
- ~735 successful logins (97%)
- ~20 failed logins (3%)
- 3-4 security incidents (brute force, SQL injection)
- Employee password resets

**Bug indicators:**
- ❌ All logins successful (no security incidents)
- ❌ Too many failed logins (>10%)
- ❌ < 700 total logins for 92 days

---

#### **TEST 10: Activity Logs** 📋
**What it tests:** Business operations tracking  
**Expected result:**  
- 120+ activities logged
- 33 CREATE_PURCHASE_ORDER (matches POs)
- Daily reports, analytics checks
- High-value sales logged

**Bug indicators:**
- ❌ < 100 activities for 3 months
- ❌ PO creations ≠ 33
- ❌ No variety in activity types

---

#### **TEST 11: Data Connections** 🔗
**What it tests:** Cross-table integrity  
**Expected result:**  
- All tables have expected record counts
- All status checks show ✅

**Bug indicators:**
- ❌ Any table shows ⚠️ status
- ❌ Major variance from expected counts

---

#### **TEST 12: Final Rankings** 🏆
**What it tests:** Complete staff performance  
**Expected result:**  
- Clear ranking 1-10
- 🥇 Danil (top performer)
- 🥈 Bilqis (2nd place)
- 🥉 Faris or Haiqal (3rd place)

**Bug indicators:**
- ❌ All staff tied
- ❌ Rankings don't make sense
- ❌ Revenue doesn't match sales count

---

## 🚨 Common Bugs & How to Identify

### **Bug 1: All Customers are VIP**
**How to find:** TEST 2 shows 100% VIP customers  
**Cause:** Customer segmentation logic error  
**Check:** `customers` table, `customer_segment` column

### **Bug 2: All Sales Same Payment Method**
**How to find:** TEST 4 shows 100% one method  
**Cause:** Payment variety not implemented  
**Check:** `sales` table, `payment_method` column

### **Bug 3: Negative Inventory Everywhere**
**How to find:** TEST 5 shows 80%+ negative  
**Cause:** Sales duplicated in inventory_transactions  
**Check:** `inventory_transactions` table

### **Bug 4: No Loyalty Points**
**How to find:** TEST 7 shows 0 points or mismatches  
**Cause:** Trigger not working  
**Check:** `loyalty_points` table, trigger `after_sale_update_customer`

### **Bug 5: No Employee Variety**
**How to find:** TEST 1 shows all staff same performance  
**Cause:** Sales not distributed by employee  
**Check:** `sales` table, `user_id` distribution

### **Bug 6: No Logins for Work Days**
**How to find:** TEST 9 shows < 500 logins  
**Cause:** Login generation incomplete  
**Check:** `login_attempts` table, should cover 92 days

---

## ✅ Expected Test Output (All Passing)

```
TEST 1: ✅ Danil top, Bilqis 2nd, clear rankings
TEST 2: ✅ Mix of VIP/Premium/Regular/New
TEST 3: ✅ ~2,080 sales per month
TEST 4: ✅ CARD 50%, CASH 30%, variety
TEST 5: ✅ RESTOCK all positive, ADJUSTMENT mixed
TEST 6: ✅ 33 POs linked to inventory
TEST 7: ✅ Points match across tables
TEST 8: ✅ 50-70% coupon usage
TEST 9: ✅ 97% success, 3% security incidents
TEST 10: ✅ 120+ activities, 33 PO logs
TEST 11: ✅ All tables correct counts
TEST 12: ✅ Clear rankings with medals
```

---

## 🎯 Final Validation Checklist

After running tests, verify:

- [ ] Employee rankings are DIVERSE (not all same)
- [ ] Customer segments are MIXED (not all VIP)
- [ ] Payment methods are VARIED (4 types used)
- [ ] Inventory RESTOCKs are POSITIVE only
- [ ] Loyalty points MATCH across 3 tables
- [ ] Coupon usage is REALISTIC (50-70%)
- [ ] Login security shows INCIDENTS
- [ ] Activity logs MATCH PO count (33)
- [ ] All data counts CORRECT
- [ ] Staff rankings show CLEAR winner

---

## 🐛 If You Find Bugs

1. **Document** which test failed
2. **Check** the relevant table
3. **Review** the corresponding SQL file (01-11)
4. **Re-import** if needed
5. **Re-run** tests to verify fix

---

## 🚀 Next Steps After Testing

1. ✅ All tests pass → **Build C++ project**
2. ✅ C++ builds successfully → **Run application**
3. ✅ App runs → **Login as superadmin**
4. ✅ Login works → **Test features in app**
5. ✅ Features work → **SUBMIT PROJECT!** 🎓

---

**Good luck with testing!** 🧪✨
