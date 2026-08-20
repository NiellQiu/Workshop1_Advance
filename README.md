# Designer Retail Security Lab

A C++17 and MySQL retail-management system presented as a transparent security-engineering case study.

> **Project status:** Educational portfolio project. Security hardening and build reproducibility are in progress. Do not use this code with real credentials, customer data, or production systems.

## Portfolio summary

This project began as a university Workshop 1 system and is now being reviewed as a post-assignment portfolio exercise. The value of this repository is not a claim that the application is production-ready; it is the documented process of examining an existing system, identifying risks, prioritising remediation, and improving the evidence behind security claims.

The current codebase demonstrates:

- C++17 object-oriented design across authentication, users, customers, inventory, sales and reporting
- MySQL access through MySQL Connector/C++
- prepared statements in the reviewed authentication and user-management paths
- role-aware menus for Superadmin, Admin, Store Manager and Sales Associate users
- account-lockout, session-timeout and activity-logging mechanisms that still require executable tests
- statistical forecasting based on moving averages, exponential smoothing and linear regression

## Security review at a glance

| Area | Evidence in the current source | Priority |
| --- | --- | --- |
| Password storage | Passwords are hashed with raw, unsalted SHA-256 through OpenSSL | P0: replace with a password-specific KDF such as Argon2id |
| Password reset authorization | Store Manager is accepted by the reset-password role check despite an admin-only message | P0: define and enforce one authorization policy |
| Bootstrap accounts | Legacy setup material contains shared demonstration credentials | P0: replace with first-run provisioning or environment-supplied values |
| Query handling | Prepared statements are present in reviewed authentication flows | P1: audit every database call and add negative tests |
| Security assurance | Legacy reports describe manual scenarios, but no executable automated test suite is present | P1: add repeatable unit, integration and abuse-case tests |
| Build reproducibility | The solution references `Workshop1_Danil.vcxproj`, which is absent from the repository | P1: restore or recreate the build manifest and verify a clean build |

See [Security Review](docs/security-review.md) and [Threat Model](docs/threat-model.md) for the evidence and limitations behind this table.

## Architecture

```mermaid
flowchart TD
    UI["Console UI and menu handlers"] --> M["Domain managers"]
    M --> DB["Database wrapper"]
    DB --> SQL[(MySQL)]
    M --> LOG["Activity logging"]
    M --> STATS["Statistical analytics"]
```

The diagram is intentionally high-level. The [Architecture Notes](docs/architecture.md) map these components to the reviewed source files and identify the main trust boundaries.

## Repository guide

| Path | Purpose |
| --- | --- |
| `src/` | C++ implementation |
| `include/` | Public project headers |
| `00_CLEAN_DATABASE_SETUP.sql` | Legacy schema and demonstration seed data; review before use |
| `config.ini.example` | Example local configuration; never commit a real `config.ini` |
| `docs/` | Portfolio architecture, threat model and source review |
| Existing root design documents | Original requirements, data-model and design material retained for traceability |

The documentation index distinguishes design evidence from legacy test claims: [Documentation Guide](docs/README.md).

## Build status

The project is Windows-oriented and currently references:

- Visual Studio with C++17 support
- MySQL 8.x
- MySQL Connector/C++
- OpenSSL 3.x

A fresh-clone build has **not** been verified because `Workshop1_Danil.vcxproj` is missing. Until the build manifest is restored and tested, this repository should be reviewed as source and documentation rather than as a runnable release.

## Hardening roadmap

1. Restore a reproducible build and dependency instructions.
2. Replace raw SHA-256 password storage and migrate legacy hashes safely.
3. Remove shared bootstrap credentials and require secure first-run provisioning.
4. Correct password-reset authorization and test every role boundary.
5. Add automated authentication, authorization, input-validation and database tests.
6. Add CI only after a clean local build can be reproduced.
7. Reassess each security finding and record evidence of closure.

## Academic provenance

The original system was created for academic work. This cleanup branch is a post-assignment portfolio presentation and security review; it is not a representation of the original submission state. No student identifier or grading material is required for the public portfolio version.

## Responsible use

Use synthetic data only. Do not deploy this application as an authentication or retail system in its current state. For reporting a security concern, follow [SECURITY.md](SECURITY.md).

