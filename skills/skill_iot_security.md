**Trigger:** Load when a task touches IoT device identity, firmware integrity, OTA update security, or fleet-wide vulnerability management — the device-side trust boundary, distinct from web/API trust boundaries.

# IoT Device & Fleet Security

Complements `skill_security.md` (web/API trust boundaries, OWASP, crypto primitive selection) — reuse its cryptography table (e.g., Ed25519/ECDSA for signatures) rather than re-deriving primitives here. This file owns the device/firmware trust boundary specifically.

## Device Identity
- Every device gets a unique credential (X.509 certificate or a key held in a TPM/secure element) — never a shared fleet-wide secret baked into firmware
- Device credentials are least-privilege: a compromised device should only be able to act as itself, never as the backend or as other devices

## Secure Boot
- Verify the firmware signature at boot before executing it
- On verification failure, refuse to boot or roll back to the last known-good image — never boot unverified firmware "just this once"

## OTA Update Integrity
- Sign every update using the signature primitives from `skill_security.md`
- Verify the signature on-device before flashing
- Deliver updates over an encrypted channel (TLS/DTLS) — never accept an unsigned or unauthenticated firmware image

## Physical & Tamper Considerations
- Assume an attacker can gain physical access to at least one device in the fleet
- Compromise of a single device must not expose fleet-wide secrets or backend admin access — this is why device identity must be unique and least-privilege

## Fleet Vulnerability Management
- Track firmware version per device so a disclosed CVE can be mapped directly to affected devices
- Roll out security patches the same way as any OTA update: canary subset first, then fleet-wide
