# QUESTION 5: SESSION MANAGEMENT POLICIES
## Designer Retail Management System

**For:** Eraser.io AI Flowchart Generation  
**Question:** "What are the expected session management policies beyond timeout (e.g., concurrent session limits, multi-factor authentication, session persistence) that may influence the login and user flows?"

---

## ANSWER: Comprehensive Session Management

---

## 1. SESSION TIMEOUT (Current Implementation)

**Setting:** 120 seconds (2 minutes) of inactivity  
**Configurable:** YES (Superadmin can change in config.ini)

### Flowchart Implementation:

```
User logs in successfully
    ↓
Create session:
  - session.user_id
  - session.login_time = NOW()
  - session.last_activity = NOW()
    ↓
[User performs action]
    ↓
Update: session.last_activity = NOW()
    ↓
[Background timer checks every 10 seconds]
    ↓
Calculate: idle_time = NOW() - last_activity
    ↓
╱──────────────────────╲
│ idle_time >= 120s?  │
╲──────────────────────╱
  │              │
  NO             YES ← TIMEOUT
  │              │
  │              ▼
  │    ┌─────────────────────────┐
  │    │ SESSION TIMEOUT HANDLER │
  │    ├─────────────────────────┤
  │    │ Display: "⏰ Session    │
  │    │ expired due to          │
  │    │ inactivity (2 min)"     │
  │    │                         │
  │    │ Log: SESSION_TIMEOUT    │
  │    │ Clear session object    │
  │    │ Return to login screen  │
  │    └─────────────────────────┘
  │              │
  ▼              ▼
[Continue]   [Login Required]
```

### Timeout Warning (30 seconds before expiration):

```
idle_time = 90 seconds (30 seconds remaining)
    ↓
Display countdown warning:
  "⚠️ Session will expire in 30 seconds"
  "Press any key to continue"
    ↓
╱─────────────────╲
│ User responds?  │
╲─────────────────╱
  YES│         │NO
     │         │
     │         └──> Continue countdown → Timeout at 120s
     ▼
Reset: last_activity = NOW()
Continue session
```

**Configuration (config.ini):**
```ini
[Security]
SESSION_TIMEOUT_SECONDS=120      # 2 minutes
SESSION_TIMEOUT_WARNING=30       # Warning 30s before
ENABLE_SESSION_TIMEOUT=1         # 1=enabled, 0=disabled
```

---

## 2. CONCURRENT SESSION LIMITS (Current Implementation)

**Policy:** **Single session per user** (one active login per username)

### Flowchart Implementation:

```
User attempts login: username = "john_manager"
    ↓
Validate credentials (SHA-256)
    ↓
Credentials valid ✅
    ↓
Check active sessions:
  SELECT * FROM active_sessions 
  WHERE username = 'john_manager'
    ↓
╱────────────────────────╲
│ Active session exists? │
╲────────────────────────╱
  │                  │
  NO                 YES ← CONCURRENT SESSION
  │                  │
  │                  ▼
  │        ┌──────────────────────────────┐
  │        │ CONCURRENT SESSION HANDLER   │
  │        ├──────────────────────────────┤
  │        │ Display warning:             │
  │        │ "⚠️ You are already logged  │
  │        │ in from another location"    │
  │        │                              │
  │        │ Current session:             │
  │        │ Location: Workstation 2      │
  │        │ IP: 192.168.1.45             │
  │        │ Login: 10:30 AM              │
  │        │                              │
  │        │ "Continue will terminate     │
  │        │  your other session."        │
  │        │                              │
  │        │ Proceed? (yes/no)            │
  │        └──────────────────────────────┘
  │                  │
  │        ╱─────────────────╲
  │        │ User confirms?  │
  │        ╲─────────────────╱
  │          YES│      │NO
  │             │      │
  │             │      └──> Cancel login
  │             │           Return to login screen
  │             ▼
  │    Terminate old session:
  │    - DELETE FROM active_sessions (old)
  │    - Log: SESSION_TERMINATED_BY_NEW_LOGIN
  │             │
  ▼             ▼
Create new session
    ↓
Display: "✅ Logged in. Previous session terminated."
```

**Database Table (active_sessions):**
```sql
CREATE TABLE active_sessions (
  session_id VARCHAR(64) PRIMARY KEY,
  user_id INT NOT NULL,
  username VARCHAR(50) NOT NULL,
  ip_address VARCHAR(45),
  workstation_name VARCHAR(100),
  login_time TIMESTAMP,
  last_activity TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);
```

**Why Single Session?**
- Security: Prevents credential sharing
- Accountability: One person per account at a time
- POS Best Practice: Typical for retail systems
- Audit Trail: Clear user-action mapping

---

## 3. MULTI-FACTOR AUTHENTICATION (MFA) - Future Enhancement

**Current Status:** NOT IMPLEMENTED  
**Planned:** Phase 2 (Future)

### Flowchart Implementation (Future):

```
User enters username + password
    ↓
Validate credentials (SHA-256)
    ↓
Credentials valid ✅
    ↓
╱──────────────────────────╲
│ MFA enabled for role?    │
╲──────────────────────────╱
  │                    │
  NO                   YES ← MFA REQUIRED
  │                    │
  │                    ▼
  │          ┌────────────────────────┐
  │          │ MFA AUTHENTICATION     │
  │          ├────────────────────────┤
  │          │ Generate 6-digit OTP   │
  │          │ (Time-based, 30s TTL)  │
  │          │                        │
  │          │ Send OTP via:          │
  │          │ ├─ SMS to phone        │
  │          │ └─ Email (backup)      │
  │          │                        │
  │          │ Display: "Enter code   │
  │          │ sent to your phone"    │
  │          └────────────────────────┘
  │                    │
  │                    ▼
  │          User enters 6-digit OTP
  │                    │
  │                    ▼
  │          ╱──────────────────────╲
  │          │ OTP valid + current? │
  │          ╲──────────────────────╱
  │            YES│            │NO
  │               │            │
  │               │            ▼
  │               │   Display: "❌ Invalid code"
  │               │   Attempts remaining: {3 - count}
  │               │            │
  │               │    ╱──────────────╲
  │               │    │ 3 failures?  │
  │               │    ╲──────────────╱
  │               │      YES│    │NO
  │               │         │    └──> Allow retry
  │               │         ▼
  │               │    Lock account (security)
  │               │         │
  ▼               ▼         ▼
Grant access    Grant    Account locked
                access   (END)
```

**MFA Requirements by Role (Future):**
- **Superadmin:** MFA REQUIRED (always)
- **Admin:** MFA REQUIRED (always)
- **Store Manager:** MFA OPTIONAL (can enable)
- **Sales Associate:** MFA DISABLED (not available)

**MFA Methods (Future):**
1. SMS OTP (primary)
2. Email OTP (backup)
3. Authenticator App (Google Authenticator) - Phase 3
4. Backup codes (10 single-use codes) - Phase 3

---

## 4. SESSION PERSISTENCE

**Current Policy:** **NON-PERSISTENT** (session clears on app exit)

### Flowchart Implementation:

```
User closes application
    ↓
╱──────────────────────╲
│ Active session?     │
╲──────────────────────╱
  │             │
  NO            YES
  │             │
  │             ▼
  │    ┌────────────────────────┐
  │    │ SESSION CLEANUP        │
  │    ├────────────────────────┤
  │    │ DELETE FROM            │
  │    │ active_sessions        │
  │    │                        │
  │    │ Log: FORCED_LOGOUT     │
  │    │ "Application closed"   │
  │    │                        │
  │    │ Clear in-memory data   │
  │    │                        │
  │    │ Close DB connections   │
  │    └────────────────────────┘
  │             │
  ▼             ▼
Exit application
```

**No "Remember Me" Feature (Current):**
- Users must login each time app starts
- Security best practice for POS systems
- Prevents unauthorized access on unattended workstations

**Future Enhancement (Optional - Phase 2):**
```
Login Screen
    ↓
Display checkbox: "☐ Remember me on this device (7 days)"
    ↓
╱─────────────────────╲
│ User checks box?    │
╲─────────────────────╱
  │              │
  NO             YES
  │              │
  │              ▼
  │    Store encrypted token:
  │    - AES-256 encrypted file
  │    - Device fingerprint (MAC + hardware ID)
  │    - Expiration: 7 days
  │              │
  │              ▼
  │    [Next app launch]
  │              │
  │              ▼
  │    ╱──────────────────╲
  │    │ Valid token?     │
  │    ╲──────────────────╱
  │      YES│       │NO
  │         │       │
  │         │       └──> Standard login
  │         ▼
  │    Auto-login (skip credentials)
  │    Display: "Welcome back!"
  │              │
  ▼              ▼
Standard     Auto-login
login        success
```

---

## 5. SESSION SECURITY MEASURES

### A. Session ID Generation:

```
On successful login:
    ↓
Generate secure session ID:
  session_id = SHA256(
    user_id + timestamp + random_salt(32 bytes)
  )
    ↓
Store in active_sessions table
    ↓
Use session_id for all authentication checks
```

### B. IP Address Tracking:

```
On login → Capture IP: 192.168.1.45
    ↓
Store in active_sessions table
    ↓
On each request:
    ↓
╱────────────────────────╲
│ Current IP = Session IP?│
╲────────────────────────╱
  YES│              │NO
     │              │
     │              ▼
     │    ┌────────────────────────┐
     │    │ SECURITY ALERT         │
     │    ├────────────────────────┤
     │    │ Log: SUSPICIOUS_       │
     │    │      ACTIVITY          │
     │    │ "IP address changed"   │
     │    │                        │
     │    │ DECISION:              │
     │    │ Strict mode enabled?   │
     │    │  YES → Force logout    │
     │    │  NO → Allow, log warn  │
     │    └────────────────────────┘
     ▼
Continue session
```

### C. Activity Logging (All Events):

```
ALL session events logged to activity_logs:

  ✅ LOGIN_SUCCESS
  ✅ LOGIN_FAILED
  ✅ LOGOUT
  ✅ SESSION_TIMEOUT
  ✅ SESSION_TERMINATED_BY_NEW_LOGIN
  ✅ FORCED_LOGOUT (app closed)
  ✅ SUSPICIOUS_ACTIVITY (IP change)
  ✅ PASSWORD_CHANGED
  
Each log entry includes:
  - user_id
  - username
  - activity_type
  - timestamp
  - ip_address
  - description
  - workstation_name
```

---

## 6. PASSWORD POLICIES (Current + Future)

### Current Implementation:
- **Minimum length:** 8 characters
- **Hashing:** SHA-256 (64-character hash)
- **Storage:** Never store plain text
- **Change:** Users can change anytime

### Future Enhancement (Phase 2):

```
Password Requirements:
  ✅ Minimum 8 characters (CURRENT)
  ⏳ At least 1 uppercase letter (FUTURE)
  ⏳ At least 1 lowercase letter (FUTURE)
  ⏳ At least 1 number (FUTURE)
  ⏳ At least 1 special character (!@#$%^&*) (FUTURE)
  ⏳ Cannot match username (FUTURE)
  ⏳ Cannot match previous 3 passwords (FUTURE)

Password Expiration (FUTURE):
  - Password age: 90 days
  - Warning at 80 days: "Password expires in 10 days"
  - Force change at 90 days
  - Grace period: 3 logins after expiration
```

---

## 7. ACCOUNT LOCKOUT POLICY (Current Implementation)

**Setting:** Account locks after 5 failed login attempts

### Flowchart Implementation:

```
Login failed (incorrect password)
    ↓
Increment: failed_login_attempts = failed_login_attempts + 1
    ↓
Log: INSERT INTO login_attempts (success=FALSE)
    ↓
╱────────────────────────────╲
│ failed_login_attempts >= 5? │
╲────────────────────────────╱
  │                      │
  NO                     YES ← ACCOUNT LOCKOUT
  │                      │
  │                      ▼
  │            ┌─────────────────────────┐
  │            │ LOCKOUT HANDLER         │
  │            ├─────────────────────────┤
  │            │ UPDATE users SET        │
  │            │   is_active = FALSE     │
  │            │                         │
  │            │ Log: ACCOUNT_LOCKED     │
  │            │                         │
  │            │ Display:                │
  │            │ "❌ Account locked due │
  │            │  to 5 failed attempts"  │
  │            │                         │
  │            │ "💡 Contact admin to   │
  │            │  unlock your account"   │
  │            │                         │
  │            │ END (no retry allowed)  │
  │            └─────────────────────────┘
  │
  ▼
Display: "❌ Invalid password"
Display: "Attempts remaining: {5 - count}"
    ↓
Allow retry (loop back to password input)
```

**Unlock Process (requires Admin/Superadmin):**
```
Admin selects: Unlock User Account
    ↓
Display locked accounts
    ↓
Admin selects user
    ↓
UPDATE users SET 
  is_active = TRUE,
  failed_login_attempts = 0
WHERE user_id = ?
    ↓
Log: ACCOUNT_UNLOCKED
    ↓
User can login again
```

---

## 8. SESSION STORAGE & CLEANUP

### Active Sessions Table:

```sql
CREATE TABLE active_sessions (
  session_id VARCHAR(64) PRIMARY KEY,
  user_id INT NOT NULL,
  username VARCHAR(50) NOT NULL,
  ip_address VARCHAR(45),
  workstation_name VARCHAR(100),
  login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
                         ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  INDEX (user_id),
  INDEX (username),
  INDEX (last_activity)
);
```

### Session Lifecycle:

```
LOGIN:
  INSERT INTO active_sessions 
  (session_id, user_id, username, ip_address, login_time, last_activity)
  VALUES (?, ?, ?, ?, NOW(), NOW())

ACTIVITY:
  UPDATE active_sessions 
  SET last_activity = NOW() 
  WHERE session_id = ?

LOGOUT:
  DELETE FROM active_sessions 
  WHERE session_id = ?
  
  Log: INSERT INTO activity_logs (LOGOUT)

TIMEOUT:
  DELETE FROM active_sessions 
  WHERE TIMESTAMPDIFF(SECOND, last_activity, NOW()) >= 120
  
  Log: INSERT INTO activity_logs (SESSION_TIMEOUT)

CLEANUP (Background job - hourly):
  DELETE FROM active_sessions 
  WHERE TIMESTAMPDIFF(SECOND, last_activity, NOW()) > 3600
```

---

## 9. SESSION SECURITY ENHANCEMENTS

### A. IP Address Monitoring:

```
On each request:
    ↓
Get current IP address
    ↓
Compare with session IP
    ↓
╱─────────────────────╲
│ IP matches?         │
╲─────────────────────╱
  YES│          │NO
     │          │
     │          ▼
     │    Log: SUSPICIOUS_ACTIVITY
     │    "IP address changed during session"
     │          │
     │    ╱─────────────────╲
     │    │ Strict mode?    │
     │    ╲─────────────────╱
     │      YES│       │NO
     │         │       │
     │         │       └──> Allow, log warning
     │         ▼
     │    Force logout
     │    Require re-authentication
     │         │
     ▼         ▼
Continue   Re-login required
```

### B. Session Hijacking Prevention:

```
Session created → Store fingerprint:
  - Browser/OS info (if web version)
  - Hardware ID (if desktop)
  - IP address
  - Workstation name
    ↓
On each request → Validate fingerprint
    ↓
╱──────────────────╲
│ Fingerprint OK?  │
╲──────────────────╱
  YES│        │NO
     │        │
     │        ▼
     │   ⚠️ SECURITY ALERT
     │   Force logout
     │   Log: POSSIBLE_HIJACK
     │        │
     ▼        ▼
Continue   Terminate session
```

---

## 10. ROLE-BASED SESSION PERMISSIONS

### Session Object Structure:

```
session = {
  session_id: "a3f5d2..." (SHA-256 hash)
  user_id: 45
  username: "john_manager"
  full_name: "John Cloud"
  email: "john@designerretail.com"
  role: "Store Manager"
  permissions: [
    "VIEW_CUSTOMERS",
    "ADD_CUSTOMERS",
    "UPDATE_CUSTOMERS",
    "PROCESS_SALES",
    "VIEW_REPORTS_STORE_LEVEL",
    ...
  ]
  login_time: "2024-10-27 10:30:00"
  last_activity: "2024-10-27 10:45:32"
  ip_address: "192.168.1.45"
  workstation: "POS-Terminal-3"
}
```

### Permission Check (on every action):

```
User selects: "Delete Customer"
    ↓
Check session permissions:
  "DELETE_CUSTOMERS" in session.permissions?
    ↓
╱───────────────────╲
│ Permission OK?    │
╲───────────────────╱
  YES│         │NO
     │         │
     │         ▼
     │    Display: "❌ Access Denied"
     │    "You don't have permission"
     │    Log: UNAUTHORIZED_ATTEMPT
     │         │
     ▼         ▼
Execute     Return to menu
action
```

---

## 11. SESSION CONFIGURATION (config.ini)

**Current Configuration:**

```ini
[Security]
SESSION_TIMEOUT_SECONDS=120         # 2 minutes idle timeout
SESSION_TIMEOUT_WARNING=30          # Warning 30s before timeout
MAX_LOGIN_ATTEMPTS=5                # Lock after 5 failures
PASSWORD_MIN_LENGTH=8               # Minimum password length
ENABLE_SESSION_TIMEOUT=1            # 1=enabled, 0=disabled
ALLOW_CONCURRENT_SESSIONS=0         # 0=single, 1=multiple allowed
LOG_ALL_ACTIVITIES=1                # 1=log all, 0=critical only
ENABLE_IP_TRACKING=1                # 1=track IP changes
STRICT_IP_ENFORCEMENT=0             # 1=force logout on IP change
MFA_ENABLED=0                       # 0=disabled (future: 1=enabled)
SESSION_PERSISTENCE_DAYS=0          # 0=no persistence (future: 7 days)
```

**Superadmin can modify these settings** (except logging - always enabled)

---

## 12. SESSION LIFECYCLE FLOWCHART

**Complete session lifecycle:**

```
┌────────────┐
│ App Launch │
└──────┬─────┘
       │
       ▼
┌──────────────┐
│ Login Screen │
└──────┬───────┘
       │
       ▼
[User authenticates]
       │
       ▼
┌─────────────────────┐
│ CREATE SESSION      │
│ - Generate ID       │
│ - Store in DB       │
│ - Set login_time    │
│ - Set last_activity │
└──────┬──────────────┘
       │
       ▼
┌──────────────────────┐
│ Active Session       │
│ [Background checks]  │
│ - Timeout monitor    │
│ - IP tracking        │
│ - Activity logging   │
└──────┬───────────────┘
       │
       ├──> User performs action
       │    └─> Update last_activity
       │        └─> Loop back
       │
       ├──> Idle >= 120s
       │    └─> SESSION_TIMEOUT
       │        └─> Clear session
       │            └─> Return to login
       │
       ├──> User logs out
       │    └─> LOGOUT
       │        └─> Clear session
       │            └─> Return to login
       │
       └──> App closed
            └─> FORCED_LOGOUT
                └─> Clear session
                    └─> Exit
```

---

## Summary for Flowchart Integration:

**Show in Login Flowchart:**
- ✅ Session creation (session ID, login time)
- ✅ Concurrent session check (terminate old session)
- ✅ MFA flow (future - show as dotted lines)

**Show in Main Loop:**
- ✅ Background timeout check (every 10 seconds)
- ✅ Update last_activity on each action
- ✅ Timeout warning (30 seconds before expiration)

**Show in Logout Flowchart:**
- ✅ Session cleanup (DELETE from active_sessions)
- ✅ Activity logging (LOGOUT event)
- ✅ Return to login screen

**Show in Error Handling:**
- ✅ IP change detection → Security alert
- ✅ Suspicious activity logging
- ✅ Force logout on critical security events

---

**These session management policies ensure security, accountability, and user-friendly experience throughout the system!**
