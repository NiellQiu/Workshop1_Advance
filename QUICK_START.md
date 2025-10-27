# Quick Start Guide

## 5-Minute Setup (If You Have All Prerequisites)

### Prerequisites Already Installed:
- ✅ XAMPP with MySQL running
- ✅ MySQL Connector/C++ 8.0
- ✅ OpenSSL
- ✅ CMake
- ✅ Visual Studio 2019/2022 or MinGW

### Steps:

1. **Import Database** (2 minutes)
   ```
   - Open http://localhost/phpmyadmin
   - Import → Choose database_schema.sql
   - Click Go
   ```

2. **Build Project** (3 minutes)
   ```cmd
   mkdir build && cd build
   cmake .. -G "Visual Studio 17 2022" -A x64
   cmake --build . --config Release
   ```

3. **Run Application**
   ```cmd
   cd Release
   DesignerRetailSystem.exe
   ```

4. **Login**
   ```
   Username: superadmin
   Password: Admin@123
   ```

Done! ✅

---

## Common Tasks Quick Reference

### Process a Sale
1. Login → Sales Processing
2. Add items by barcode (Option 1)
3. View cart (Option 3)
4. Checkout (Option 9)
5. Select payment method
6. Enter payment amount
7. Receipt generated!

### Add New Product
1. Login → Inventory Management
2. Add New Product (Option 2)
3. Enter: barcode, name, category, price, cost, stock
4. Product added!

### View Reports
1. Login → Reports
2. Choose report type
3. Enter date range if needed
4. View/Export

### Create New User
1. Login as Admin/Superadmin
2. User Management → Create New User
3. Enter details and assign role
4. User created!

---

## Default Test Data

### Login Credentials
```
Username: superadmin
Password: Admin@123
```

### Sample Products (Already in DB)
- Designer Dress - Black (Barcode: 8901234567890)
- Leather Handbag - Brown (Barcode: 8901234567891)
- Designer Sunglasses (Barcode: 8901234567892)
- High Heel Shoes - Red (Barcode: 8901234567893)
- Gold Necklace (Barcode: 8901234567894)

### Sample Coupons
- `WELCOME10` - 10% off on purchases over $100
- `SAVE50` - $50 off on purchases over $200
- `VIP20` - 20% off on purchases over $500

---

## Quick Troubleshooting

### Can't connect to database?
```
✓ Check XAMPP MySQL is running (green)
✓ Check config.ini settings
✓ Verify database exists in phpMyAdmin
```

### Build errors?
```
✓ Ensure 64-bit compiler
✓ Check MySQL Connector path in CMakeLists.txt
✓ Verify all dependencies installed
```

### Application crashes?
```
✓ Copy required DLLs to build/Release/
✓ Check database connection
✓ Verify config.ini exists
```

---

## Keyboard Shortcuts & Tips

### Navigation
- Enter menu number and press Enter
- Option 0 always returns to previous menu
- Logout with Option 0 from main menu

### Input Tips
- Press Enter after each input
- Use YYYY-MM-DD for dates
- Barcode scanning: Just type or scan
- Password: Characters are hidden while typing

---

## Role Permissions Quick Reference

| Feature | Superadmin | Admin | Store Mgr | Sales Assoc |
|---------|:----------:|:-----:|:---------:|:-----------:|
| Process Sales | ✅ | ✅ | ✅ | ✅ |
| Manage Inventory | ✅ | ✅ | ✅ | ❌ |
| View Reports | ✅ | ✅ | ✅ | ❌ |
| Create Users | ✅ | ✅ | ❌ | ❌ |
| Manage All Roles | ✅ | ❌ | ❌ | ❌ |
| System Config | ✅ | ❌ | ❌ | ❌ |

---

## Important File Locations

```
Config File:     ./config.ini
Database Schema: ./database_schema.sql
Receipts:        ./receipts/
Reports:         ./reports/
Logs:            ./logs/
```

---

## Safety Features

✅ **Auto-logout after 2 minutes of inactivity**
✅ **Account locks after 5 failed login attempts**
✅ **All passwords are SHA-256 hashed**
✅ **SQL injection prevention**
✅ **Input validation on all fields**
✅ **Memory leak prevention with smart pointers**

---

## Getting Started Checklist

- [ ] XAMPP MySQL is running
- [ ] Database imported successfully
- [ ] Application builds without errors
- [ ] Can login with default credentials
- [ ] Changed default password
- [ ] Created at least one test sale
- [ ] Viewed inventory
- [ ] Generated a report

---

## Next Steps

1. **Change default password immediately!**
2. Create additional user accounts
3. Add your actual products
4. Set up your categories
5. Configure tax rates
6. Test sales workflow
7. Create database backup

---

## Support Resources

- README.md - Complete documentation
- INSTALLATION_GUIDE.md - Detailed setup instructions
- BUILD_INSTRUCTIONS.md - Build options and troubleshooting
- database_schema.sql - Database structure and sample data

---

## Pro Tips

💡 **Backup daily**: Export database from phpMyAdmin
💡 **Low stock alerts**: Check regularly in main menu
💡 **Strong passwords**: Use uppercase, lowercase, digits, special chars
💡 **Test mode**: Use sample data to learn the system first
💡 **Receipt copies**: Auto-saved in receipts/ folder
💡 **Report exports**: Save to CSV for Excel analysis

---

**Remember: The default password Admin@123 should be changed immediately!**

Happy Retailing! 🛍️
