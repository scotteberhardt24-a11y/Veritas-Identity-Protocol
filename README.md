# Veritas Identity Protocol (VIP)

**Version:** 0.9.1 Working Draft  
**Date:** December 2026  
**Status:** Open Standard Candidate

## Overview

The Veritas Identity Protocol (VIP) is an open protocol for **lifetime, soulbound, truth-only professional identity**.

It defines a portable, privacy-preserving, blockchain-anchored Trust Passport that follows a worker across platforms. The goal is a common, open identity layer for professional work, built on existing standards (W3C DIDs and Verifiable Credentials) rather than replacing them.

**Tagline:** One Badge. Any Job. Everywhere.

## Live Deployments

### Polygon Amoy (Testnet)

- **Status**: Live on testnet (source verified)
- **Contract**: `0xA72B7F1492A2d8FF20d5886f6AD19267afa9b5DB`
- **Explorer**: [View verified source on Polygonscan](https://amoy.polygonscan.com/address/0xA72B7F1492A2d8FF20d5886f6AD19267afa9b5DB#code)
- **Test passports minted**: 2+

The first live implementation is `VeritasTrustPassport`. The minimal `IVIPPassport` interface is the long-term protocol target; a conformance mapping between the two is planned.

## Architecture

See [`diagrams/architecture.md`](diagrams/architecture.md) for the layer diagram.

## Core Principles

1. One verified human, one primary passport (enforced through multiple independent uniqueness providers)
2. History is append-only: negative events are never erased, and errors are corrected by later offsetting events
3. Only dual-attested or oracle-verified real acts increase trust
4. Time and continuous consistency are first-class inputs
5. Privacy by default: personal data stays off-chain; only commitments, hashes, and attestations are anchored
6. The worker owns the identity through cryptographic control and a soulbound token
7. Open standard first; commercial application layer second
8. Cryptographic agility by design, with hybrid post-quantum support for new keys

## Package Contents

```
Veritas-Identity-Protocol/
├── README.md                          <- You are here
├── LICENSE                            (Apache-2.0)
├── specs/
│   ├── vip-core.md                    <- Core Protocol Specification
│   ├── did-vip-method.md              <- did:vip Method Specification
│   ├── passport-interface.md          <- Soulbound Passport Interface
│   ├── uniqueness-policy.md           <- Uniqueness & Nullifier Policy
│   ├── truscore-algorithm-v1.md       <- TruScore formula v1
│   ├── truscore-principles.md         <- TruScore Calculation Principles
│   ├── recovery.md                    <- Recovery Specification
│   ├── security-considerations.md     <- Security Considerations
│   ├── implementation-roadmap.md      <- Implementation Roadmap
│   └── pop-matrix.md                  <- Weighted PoP Provider Matrix
├── schemas/
│   ├── work-history-credential.json
│   ├── skill-badge-credential.json
│   └── truscore-snapshot.json
├── contracts/
│   └── IVIPPassport.sol               <- Interface draft
└── diagrams/
    └── architecture.md                <- Layer architecture diagram
```

## Quick Start for Implementers

1. Read `specs/vip-core.md`
2. Review `specs/did-vip-method.md` and `specs/passport-interface.md`
3. Implement uniqueness according to `specs/uniqueness-policy.md`
4. Compute scores with `specs/truscore-algorithm-v1.md`
5. Use the credential schemas in `/schemas`
6. Follow the roadmap in `specs/implementation-roadmap.md`

## Standardization Path (planned)

- Register `did:vip` in the W3C DID Methods registry
- Contribute to the W3C DID and Verifiable Credentials Working Groups
- Propose a professional soulbound identity ERC
- Establish a Veritas Foundation to steward the open standard

## License

Apache-2.0. See the [LICENSE](LICENSE) file. Specification documents are intended for open implementation.

## Contact / Contribution

This is a working draft produced for the Veritas Network project ([veritas-truscore.com](https://veritas-truscore.com)). Open an issue on this repository for questions, feedback, or contributions.

---

**One Badge. Any Job. Everywhere.**
