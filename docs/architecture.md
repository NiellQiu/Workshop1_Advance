# Architecture Notes

## Scope

These notes describe the repository structure observed during source inspection. They do not claim that the application has been compiled or dynamically tested from a fresh clone.

## Component map

| Component | Main files | Responsibility observed from source |
| --- | --- | --- |
| Entry point and menus | `src/main.cpp`, `src/MenuHandlers.cpp` | Console flow and role-aware feature navigation |
| Authentication | `src/AuthManager.cpp`, `include/AuthManager.h` | Login, password handling, session timeout and account lockout |
| Users and roles | `src/UserManager.cpp`, `src/User.cpp` | User records, role-related actions and password operations |
| Customer and inventory | `src/CustomerManager.cpp`, `src/InventoryManager.cpp` | Customer and product-stock workflows |
| Sales and coupons | `src/SalesModule.cpp`, `src/CouponManager.cpp` | Transaction and discount workflows |
| Reporting | `src/ReportingModule.cpp` | Business reports based on stored data |
| Statistical modules | `src/AIAnalytics.cpp`, `src/AIForecasting.cpp` | Linear regression, moving averages, exponential smoothing and rule-based recommendations |
| Data access | `src/Database.cpp`, `include/Database.h` | MySQL connection and statement helpers |
| Logging and configuration | `src/ActivityLogger.cpp`, `src/Logger.cpp`, `src/Config.cpp` | Activity records, local logs and configuration loading |

## Data flow

```mermaid
flowchart TD
    INPUT["User input"] --> UI["Console menus"]
    UI --> AUTH["Authentication and role checks"]
    UI --> DOMAIN["Domain managers"]
    AUTH --> DATA["Database wrapper"]
    DOMAIN --> DATA
    DATA --> MYSQL[(MySQL database)]
    AUTH --> AUDIT["Activity logs"]
    DOMAIN --> AUDIT
```

## Trust boundaries

1. **Console input → application:** usernames, passwords, search terms, quantities and identifiers must be validated.
2. **Application → MySQL:** every value crossing this boundary should use parameterised queries and least-privilege database credentials.
3. **Configuration → process:** local configuration can expose database credentials if committed, logged or distributed incorrectly.
4. **Application → files:** logs, reports, receipts and backups may contain business or personal data and need controlled paths and permissions.
5. **External libraries → application:** MySQL Connector/C++ and OpenSSL add dependency and binary-loading risk that must be documented and patched.

## Reproducibility gap

`Workshop1_Danil.sln` references `Workshop1_Danil.vcxproj`, but that project file is absent. Dependency paths and build flags therefore cannot be verified from the repository alone. Restoring a version-controlled build manifest is required before adding a meaningful build badge or CI workflow.

