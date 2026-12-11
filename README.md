# PhoneSync — Smart Phone Transfer & Backup

PhoneSync is a cross-platform concept for moving, synchronizing, backing up, and restoring personal data across phones.

## Project status

This repository contains the first web MVP shell and a FastAPI foundation. The current web experience is an interactive product preview. It does **not** yet transfer, upload, encrypt, or restore real personal data. The backend currently exposes health and capability endpoints only.

## Product goals

- Android and iOS companion apps
- Web dashboard
- Direct device-to-device transfer where supported
- Optional encrypted cloud backups
- Restore contacts, photos, videos, documents, and supported settings
- Official re-authentication flows for third-party apps

## Security baseline — Maximum

- Encrypt data on the client before any future cloud upload.
- Use passkeys or strong passwords plus multi-factor authentication.
- Bind trusted devices using platform secure storage where available.
- Require step-up verification for new devices, recovery, export, and deletion.
- Keep recovery material under user control; no hidden master key.
- Never collect banking PINs, CVVs, passwords, SMS codes, device passcodes, Telegram session tokens, or raw biometric templates.
- Do not claim zero-knowledge until the complete key lifecycle has been independently reviewed.

Third-party app-private data, banking credentials, operating-system secrets, and all device settings cannot generally be exported by an ordinary app. Integrations must use official platform/provider APIs and re-authentication.

## Run the web preview

Open `web/index.html` in a browser. No build step is required.

## Run the API

```bash
cd backend
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

API docs: `http://127.0.0.1:8000/docs`

## Roadmap

1. UX and API foundation
2. Secure account and trusted-device flows
3. Local transfer prototype
4. Client-side encrypted backup and recovery-key lifecycle
5. Android/iOS apps and supported integrations
6. Independent security review and production readiness

## License

Not yet selected.
