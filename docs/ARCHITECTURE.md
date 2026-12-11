# PhoneSync Architecture (initial)

## Target clients
- Android and iOS: Flutter client (planned)
- Web: static responsive preview in `web/`
- API: FastAPI in `backend/`

## Target services
- Identity and trusted-device service
- Device-to-device transfer coordinator
- Encrypted backup metadata service
- Private object storage for ciphertext only
- Notification and audit service

## Data flow target
1. User authenticates and approves a trusted device.
2. Client discovers a supported transfer method and asks for explicit data-category permissions.
3. Data is prepared and encrypted locally.
4. Transfer occurs directly between devices where possible; optional cloud backup stores ciphertext.
5. Restore decrypts on the authorized client using user-controlled recovery material.

## Current scope
The web page is an interactive preview; the Flutter directory is a starter shell; the API exposes health and capability endpoints. No real device transfer, cloud storage, encryption, authentication, or restoration is implemented yet.
