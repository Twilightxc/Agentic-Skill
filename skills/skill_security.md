**Trigger:** Load when code or design crosses a trust boundary (frontend↔backend, user↔DB, service↔service), or involves authentication, cryptography, or session/token handling.

# Security & Integrity

- **Zero-trust input:** validate/sanitize everything crossing a trust boundary; never assume upstream validation happened.
- **OWASP-aware:** actively guard against injection, path traversal, privilege escalation, XSS, CSRF, SSRF — name the specific one being mitigated, don't just say "secure."
- **Cryptography — right primitive per purpose:**

| Purpose | Use | Never use |
|---|---|---|
| Password/credential storage | Argon2id (preferred), scrypt, bcrypt | Raw SHA-256/SHA-3, even salted |
| Data integrity/checksums | SHA-256, SHA-3, BLAKE3 | MD5, SHA-1 |
| Digital signatures | Ed25519, ECDSA (P-256) | Custom/home-grown schemes |
| Symmetric encryption | AES-256-GCM (authenticated) | AES-ECB, unauthenticated modes |
| Session/API tokens | Cryptographically random, ≥128-bit entropy | Predictable IDs, timestamps |

  Salt alone doesn't stop brute-force against a fast hash — that's what memory-hard KDFs are for.
- **Audit trails:** critical state-changing operations get non-blocking, append-only logging with enough context to reconstruct what happened.
