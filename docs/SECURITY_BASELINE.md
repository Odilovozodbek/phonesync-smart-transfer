# PhoneSync — Maximum Security Baseline

## Current implementation status

This document describes required security properties, not features already delivered. The current API does not accept personal files, authenticate users, or store backups.

## Identity and access

- Prefer passkeys/WebAuthn and require MFA for sensitive account actions.
- Bind trusted devices using platform secure hardware/keystore where available.
- Require approval from a trusted device or a carefully designed recovery flow when adding a device.
- Apply step-up verification to account recovery, backup export, recovery-method changes, and deletion.
- Rate-limit authentication and recovery attempts; notify users of new-device activity.

## Data protection

- Encrypt data on the client before cloud upload.
- Use a unique data-encryption key per backup/version and authenticated encryption.
- Keep recovery material separate from the cloud account; clearly explain that losing all recovery material can make backups unrecoverable.
- Use TLS in transit and private object storage with short-lived scoped access.
- Minimize metadata and define retention/deletion behavior.
- Never put secrets or personal data in logs, analytics, or crash reports.

## Explicitly prohibited collection

Never collect or store banking passwords, card PINs, CVVs, SMS one-time codes, device unlock passcodes, Telegram session tokens/passwords, or raw biometric templates/face videos.

Banking apps must be re-linked through official bank flows. Telegram accounts must use Telegram's official sign-in and cloud synchronization. Ordinary apps cannot export arbitrary third-party app-private data or all operating-system settings.

## Identity verification

Passport/ID and face/liveness verification may only be added through an authorized provider after privacy impact assessment, legal review, and explicit user consent. Store the minimum verification result required; avoid retaining raw identity documents or biometric material unless legally required.

## Release gates

1. Threat model and privacy impact assessment.
2. Cryptographic design review and key lifecycle tests.
3. Independent penetration test and remediation.
4. Platform permission review for Android and iOS.
5. Jurisdictional legal review and clear user-facing consent.
6. Backup restore, deletion, revocation, and disaster-recovery tests.

Do not describe the product as zero-knowledge until the complete key lifecycle has been independently verified.
