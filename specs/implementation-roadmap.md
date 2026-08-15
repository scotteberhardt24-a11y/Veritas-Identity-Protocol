# VIP Implementation Roadmap

**Version**: 0.9  
**Date**: August 2026

## Phase 0 — Foundations (Q3–Q4 2026)

**Goal**: Lock design and publish open package

- Finalize VIP Specification v0.9 → v1.0 candidate
- Publish full GitHub package
- Draft `did:vip` method and register intent
- Reference smart contract interface
- Credential schemas
- Uniqueness policy and PoP matrix
- Initial security considerations

**Exit**: Public repo live, core team aligned, ready for parallel implementation

## Phase 1 — Core MVP (Q1–Q2 2027)

**Goal**: Working end-to-end passport

- Soulbound passport contract on Polygon (Amoy → Mainnet)
- `did:vip` resolver
- Uniqueness integration (World ID + Human Passport fallback)
- Basic credential issuance (WorkHistory, TruScoreSnapshot)
- Selective disclosure (BBS + SD-JWT)
- Simple holder wallet / agent
- TruScore v1 engine

**Exit**: User can mint passport, receive attested credentials, and generate selective disclosure presentations that third parties can verify

## Phase 2 — Production Hardening (Q3–Q4 2027)

**Goal**: Robust, auditable, externally usable

- Full recovery flow
- Soft/hard freeze status lists
- Behavioral continuity signals
- Social vouching
- Security audits + bug bounty
- Developer SDKs and badge widget
- External integrator documentation
- Quantum-hybrid key support

**Exit**: External platforms can integrate; protocol survives realistic attacks

## Phase 3 — Portability & Network Effects (2028)

**Goal**: Badge appears on platforms Veritas does not own

- Cross-platform reputation import (verified + discounted)
- Advanced predicates
- Browser extension + embeddable badge
- Multi-chain presence
- Enterprise and early government pilots
- Decentralized dispute elements

**Exit**: Measurable usage outside the Veritas application

## Phase 4 — Infrastructure Status (2029–2030)

**Goal**: VIP becomes recognized infrastructure

- Independent implementations
- Formal standardization progress
- AI-agent subject support
- Physical / NFC linking options
- Regional calibration and broader recognition
- Foundation-led governance

**Exit**: Multiple independent implementations; protocol treated as professional identity infrastructure

## Cross-Cutting Work

- Continuous security and privacy reviews
- Standards alignment (W3C DID, VC, BBS, SD-JWT)
- Cryptographic agility
- Open documentation and education
- Legal and compliance readiness (GDPR-style ownership via NFT)

---

This roadmap is indicative and will be refined based on implementation learnings.
