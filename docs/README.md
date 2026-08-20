# Documentation Guide

This index separates portfolio-ready engineering evidence from legacy project records.

## Build

- [Visual Studio 2019 Build Guide](../BUILDING_VS2019.md) — x64 toolchain, dependency paths, outputs and troubleshooting

## Security and architecture

- [Architecture Notes](architecture.md) — component map, dependencies and trust boundaries
- [Threat Model](threat-model.md) — assets, assumptions, misuse cases and mitigations
- [Security Review](security-review.md) — source-inspection findings and remediation priorities

## Original design evidence

These files remain at the repository root to preserve history and traceability:

- [Business Rules](../BUSINESS_RULES.md)
- [Data Dictionary](../DATA_DICTIONARY.md)
- [Data Model](../DATA_MODEL.md)
- [Flowchart](../FLOWCHART.md)
- [Input and Output Design](../INPUT_OUTPUT_DESIGN.md)

## Legacy reports

The root-level files named `COMPREHENSIVE_*`, `SYSTEM_*`, `VERIFICATION_REPORT.md`, `FIXES_SUMMARY.md` and similar documents are retained unchanged on this non-destructive branch. They should be treated as historical notes, not independent proof of test coverage, security or production readiness.

Before any legacy claim is repeated in the README, it should be backed by a reproducible command, test artifact or CI run.
