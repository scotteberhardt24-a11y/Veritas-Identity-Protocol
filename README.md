# Veritas Identity Protocol (VIP)

**Version**: 0.9 Working Draft  
**Date**: August 2026  
**Status**: Open Standard Candidate

## Overview

The Veritas Identity Protocol (VIP) is an open protocol for **lifetime, soulbound, truth-only professional identity**.

It provides a portable, privacy-preserving, blockchain-anchored Trust Passport that follows a worker across any platform. The goal is to become infrastructure-grade professional identity — the equivalent of HTTPS for security or DIDs for decentralized identity.

## Live Deployments
### Polygon Amoy (Testnet)
- **Status**: Live (source verified)
- **Contract**: `0xA72B7F1492A2d8FF20d5886f6AD19267afa9b5DB`
- **Explorer**: 
https://amoy.polygonscan.com/address/0xA72B7F1492A2d8FF20d5886f6AD19267afa9b5DB#code
- **Mints**: 2+ test passports on-chain
The first live implementation uses `VeritasTrustPassport` on Polygon Amoy.  
The minimal `IVIPPassport` interface remains the long-term protocol 
target.

**Tagline**: One Badge. Any Job. Everywhere.

## Core Principles

1. One human → one primary passport for life
2. History is append-only (negative events are permanent)
3. Only dual-attested or oracle-verified real acts increase trust
4. Time and continuous consistency are first-class inputs
5. Privacy by default via selective disclosure
6. Worker owns the identity via cryptographic control + soulbound token
7. Open standard first; commercial application layer second
8. Cryptographic agility and post-quantum readiness required

## Package Contents

```
veritas-identity-protocol/
├── README.md                          ← You are here
├── LICENSE
├── specs/
│  ├── truscore-algorithm-v1.md   ← TruScore formula v1
│   ├── vip-core.md                    ← Core Protocol Specification
│   ├── did-vip-method.md              ← did:vip Method Specification
│   ├── passport-interface.md          ← Soulbound Passport Interface
│   ├── uniqueness-policy.md           ← Uniqueness & Nullifier Policy
│   ├── truscore-principles.md         ← TruScore Calculation Principles
│   ├── recovery.md                    ← Recovery Specification
│   ├── security-considerations.md     ← Security Considerations
│   ├── implementation-roadmap.md      ← Implementation Roadmap
│   └── pop-matrix.md                  ← Weighted PoP Provider Matrix
├── schemas/
│   ├── work-history-credential.json
│   ├── skill-badge-credential.json
│   └── truscore-snapshot.json
├── contracts/
│   └── IVIPPassport.sol               ← Interface draft
└── diagrams/                          ← (placeholder for architecture diagrams)
```

## Quick Start for Implementers

1. Read `specs/vip-core.md`
2. Review `specs/did-vip-method.md` and `specs/passport-interface.md`
3. Implement uniqueness according to `specs/uniqueness-policy.md`
4. Use the credential schemas in `/schemas`
5. Follow the roadmap in `specs/implementation-roadmap.md`

## Standardization Path

- Register `did:vip` in the W3C DID Methods registry
- Contribute to W3C DID and Verifiable Credentials Working Groups
- Propose a professional soulbound identity ERC
- Establish Veritas Foundation to steward the open standard

## License

See LICENSE file. Specification documents are intended for open implementation.

## Contact / Contribution

This is a working draft produced for the Veritas Network project (veritas-truscore.com).

---

**One Badge. Any Job. Everywhere.**
