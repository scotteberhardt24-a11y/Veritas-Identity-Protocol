# VIP Package — Instructions

**How to use this package**

---

## 1. For Project Founders / Leadership

1. Read `docs/ONE-PAGE-SUMMARY.md` (2 minutes)
2. Read `specs/vip-core.md` (core principles and architecture)
3. Review `specs/implementation-roadmap.md` for phasing
4. Decide on open-source timing and Foundation structure
5. Use the weighted matrix in `specs/pop-matrix.md` when choosing uniqueness providers

---

## 2. For Protocol / Standards Work

1. Start with `specs/vip-core.md` + `specs/did-vip-method.md`
2. Use `specs/passport-interface.md` and `contracts/IVIPPassport.sol` as the on-chain baseline
3. Follow `specs/uniqueness-policy.md` for nullifier design
4. Prepare `did:vip` registration using the method document
5. Keep `specs/security-considerations.md` updated as the threat model matures

---

## 3. For Engineers / Implementers

### Immediate next technical steps
1. Deploy a test version of the soulbound contract on Polygon Amoy using the interface in `/contracts`
2. Implement a basic `did:vip` resolver
3. Integrate World ID (IDKit) for uniqueness according to `specs/uniqueness-policy.md`
4. Issue the three example credentials in `/schemas` as the first credential types
5. Add selective disclosure (start with SD-JWT for speed, plan BBS for privacy)

### Recommended reading order
1. `specs/vip-core.md`
2. `specs/uniqueness-policy.md`
3. `specs/passport-interface.md`
4. `specs/truscore-principles.md`
5. `specs/recovery.md`
6. Credential schemas in `/schemas`

---

## 4. For External Platforms / Integrators

- Resolve any `did:vip` identifier
- Request a selective disclosure presentation (TruScore threshold + job count + no recent lost disputes, etc.)
- Verify the presentation against the issuer’s keys and status list
- Display the badge / score without needing the full history

A public verifier SDK and badge widget are planned for Phase 2.

---

## 5. File Map (Quick Reference)

| File | Purpose |
|------|---------|
| `README.md` | Package overview |
| `docs/ONE-PAGE-SUMMARY.md` | Executive one-pager |
| `docs/INSTRUCTIONS.md` | This file |
| `specs/vip-core.md` | Normative core specification |
| `specs/did-vip-method.md` | DID method |
| `specs/passport-interface.md` | On-chain interface |
| `specs/uniqueness-policy.md` | How one-human is enforced |
| `specs/truscore-principles.md` | How score is calculated |
| `specs/recovery.md` | How recovery works |
| `specs/security-considerations.md` | Threats and defenses |
| `specs/implementation-roadmap.md` | Phased plan |
| `specs/pop-matrix.md` | PoP provider scoring |
| `schemas/*.json` | Example credentials |
| `contracts/IVIPPassport.sol` | Solidity interface |

---

## 6. Licensing

All documents and code in this package are under the Apache License 2.0 (see `LICENSE`). You may implement the protocol freely.

---

## 7. What Still Needs to Be Built / Commissioned

- Production smart contracts with audits
- Full reference SDK (TypeScript recommended)
- Live World ID + Human Passport integration
- Formal security audit
- Veritas Foundation legal setup
- Conformance test suite

This package gives you the complete design foundation to begin those steps.

---

**Questions or contributions**: Use the GitHub repository once published.
