# Security Review

**Review date:** 2026-08-20  
**Baseline reviewed:** `main` before the `portfolio-cleanup` documentation commit  
**Method:** Static inspection of repository structure and selected authentication, user-management, configuration and database-setup files

## Review limitations

The baseline security review was static: the application was not fuzzed, penetration-tested or exercised against a live database. Later cleanup work restored the Visual Studio project and passed isolated C++17 syntax, link and startup/exit checks, including Oracle Connector/C++ 8.0.33 API headers and Windows-only code paths. Those checks used test doubles and are not a genuine MSVC/vendor-library build or proof of runtime security. Findings below remain source-review findings, not comprehensive coverage.

## Findings

### SR-01 — Passwords use raw, unsalted SHA-256

**Priority:** P0  
**Evidence:** `src/AuthManager.cpp` calls OpenSSL `SHA256()` directly on the password. The user table stores `password_hash` without a per-user salt in the reviewed public baseline.

**Impact:** A copied database permits fast offline guessing and identical passwords produce identical hashes.

**Recommended remediation:** Introduce a password-specific KDF such as Argon2id through a maintained library, generate a unique salt automatically, define migration behaviour for legacy hashes, and test registration, login, password change and reset paths.

### SR-02 — Password-reset authorization contradicts its stated policy

**Priority:** P0  
**Evidence:** `AuthManager::resetPassword()` accepts `Admin`, `Superadmin` and `Store Manager`, while its error message states that only admins can reset passwords.

**Impact:** If Store Manager is not intended to administer credentials, the implementation grants excess privilege.

**Recommended remediation:** Approve a role/action matrix, enforce it in one reusable authorization layer and add allow/deny tests for every role.

### SR-03 — Shared demonstration credentials are distributed

**Priority:** P0  
**Evidence:** Legacy README, configuration comments, SQL seed data and login guidance disclose one shared demonstration password.

**Impact:** Reuse outside an isolated demonstration environment would allow immediate access and trains insecure bootstrap practice.

**Recommended remediation:** Remove fixed passwords, provision the first administrator interactively or through a secret supplied at runtime, and force a password change where appropriate.

### SR-04 — Security and production claims lack reproducible evidence

**Priority:** P1  
**Evidence:** Legacy reports claim complete coverage, hundreds of passing scenarios and production readiness, but the repository has no executable automated test suite or CI artifact supporting those percentages.

**Impact:** Reviewers cannot reproduce the assurance claims, reducing trust in otherwise useful project work.

**Recommended remediation:** Relabel historical reports as manual checklists, add executable tests and link each claim to a command and artifact.

### SR-05 — Fresh-clone build cannot be reproduced

**Priority:** P1  
**Evidence:** `Workshop1_Danil.sln` references `Workshop1_Danil.vcxproj`, which is absent from the repository root.

**Impact:** Reviewers cannot verify compiler settings, linked libraries or security fixes through a clean build.

**Recommended remediation:** Restore or recreate the project manifest, pin documented dependency versions and verify a clean Release build.

**Cleanup status:** Project and filter files, dependency templates and VS2019 instructions are restored. Isolated validation passes; a clean MSVC v142 Release build with the real x64 libraries remains open.

### SR-06 — Example database guidance uses an over-privileged local account

**Priority:** P1  
**Evidence:** Legacy setup guidance recommends the MySQL `root` account with no password under a default local XAMPP setup.

**Impact:** Copying the example beyond an isolated local lab creates unnecessary database privilege and credential risk.

**Recommended remediation:** Provide SQL for a dedicated least-privilege application account and use placeholders rather than a blank-password example.

## Positive controls observed

The reviewed source includes prepared statements in authentication flows, account-lockout logic, session-timeout handling, activity logging and role-aware menus. These are useful design elements, but their correctness and consistency still need executable tests.

## Closure criteria

A finding should be marked resolved only when the code change, regression test, clean-build result and updated documentation can all be linked from this file.
