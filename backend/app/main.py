from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

app = FastAPI(
    title="PhoneSync API",
    version="0.1.0",
    description="Initial API foundation. No personal data is accepted or stored yet.",
)

# Development origins only. Replace with explicit production origins before deployment.
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5500", "http://127.0.0.1:5500"],
    allow_credentials=False,
    allow_methods=["GET"],
    allow_headers=["Content-Type"],
)


class Capability(BaseModel):
    feature: str
    status: str
    note: str


@app.get("/")
def root():
    return {"name": "PhoneSync API", "version": app.version, "status": "foundation"}


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/api/v1/capabilities", response_model=list[Capability])
def capabilities():
    return [
        Capability(feature="device_transfer", status="planned", note="Not implemented yet."),
        Capability(feature="encrypted_backup", status="planned", note="Client-side encryption and key lifecycle are required."),
        Capability(feature="restore", status="planned", note="No personal data is stored by this API."),
        Capability(feature="account_security", status="planned", note="Passkeys, MFA, trusted devices, and recovery are not implemented."),
    ]
