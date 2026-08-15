# VIP Selective Disclosure Policy

**Version**: 0.9.1  
**Date**: August 2026  
**Status**: Normative for VIP implementations

## 1. Purpose

This document defines how selective disclosure is handled in the Veritas Identity Protocol.  
VIP requires strong privacy while remaining practical to implement and widely verifiable.

## 2. Dual-Mechanism Approach (Normative)

VIP **MUST** support two selective disclosure mechanisms:

| Priority | Mechanism              | Cryptosuite / Format      | Role in VIP                          |
|----------|------------------------|---------------------------|--------------------------------------|
| **1 (Preferred)** | BBS Signature Scheme | `bbs-2023` (W3C Data Integrity) | Long-term preferred for unlinkability and strong privacy |
| **2 (Required near-term)** | SD-JWT / SD-JWT-VC | Selective Disclosure for JWTs | Practical, widely compatible path for Phase 1 |

### 2.1 Design Rationale

- **BBS** provides native multi-message signatures, efficient zero-knowledge selective disclosure, and strong unlinkability properties. It is the cryptographically superior choice for a lifetime professional identity.
- **SD-JWT** is significantly easier to implement today, has broader library and verifier support, and allows VIP to ship a working selective-disclosure flow quickly.

Both mechanisms remain first-class citizens of the protocol. An implementation that only supports one is non-compliant with the full VIP vision, but Phase 1 implementations **MAY** ship with SD-JWT only while BBS support is under active development.

## 3. Mandatory vs Selectively Disclosable Claims

The following claims **MUST NOT** be selectively disclosed (they are always revealed when a credential is presented):

- `issuer`
- Credential `type`
- `validFrom` / `validUntil` (or equivalent validity)
- Subject identifier (`credentialSubject.id` / DID)
- Credential status information (or a status reference)

All other claims (job details, skill levels, numeric TruScore value, specific dispute outcomes, etc.) **MAY** be selectively disclosed.

## 4. Implementation Requirements

### 4.1 Phase 1 (Near-term)
- Implementations **MUST** support SD-JWT (or SD-JWT-VC) selective disclosure.
- Implementations **SHOULD** begin evaluation and prototyping of BBS (`bbs-2023`).
- A holder **MUST** be able to generate a presentation that reveals only a permitted subset of claims.

### 4.2 Phase 2 and beyond
- Implementations **SHOULD** support both SD-JWT and BBS.
- New high-assurance credentials **SHOULD** prefer BBS when the holder and verifier both support it.
- The protocol remains crypto-agile: future post-quantum selective disclosure suites may be added.

### 4.3 Holder & Verifier Behavior
- A verifier that receives a BBS-derived proof **MUST** be able to verify it according to the W3C BBS Cryptosuite.
- A verifier that receives an SD-JWT presentation **MUST** be able to verify it according to the SD-JWT specification.
- Holders **SHOULD** prefer BBS presentations when both parties support it.

## 5. Unlinkability Goals

- BBS-derived proofs are designed to be unlinkable across presentations (under the scheme’s assumptions).
- SD-JWT presentations have weaker unlinkability properties; implementers **MUST** document this limitation when SD-JWT is used.
- VIP strongly prefers mechanisms that minimize correlation risk for a lifetime professional identity.

## 6. Future Extensions

- Blind BBS / anonymous holder binding
- Credential-bound pseudonyms
- Post-quantum selective disclosure suites (when mature)
- Predicates over hidden values (range proofs, etc.) where supported by the underlying scheme

## 7. Phase 1 Concrete Profile

For Phase 1 implementations, the concrete rules for using SD-JWT-VC (media type, required claims, `vct` values, and disclosure rules) are defined in [`sd-jwt-vc-profile.md`](sd-jwt-vc-profile.md).

## 8. References

- VIP SD-JWT-VC Profile (`sd-jwt-vc-profile.md`)
- W3C Data Integrity BBS Cryptosuites v1.0 (`bbs-2023`)
- IETF Selective Disclosure for JWTs (SD-JWT)
- SD-JWT-VC
- IETF CFRG BBS Signature Scheme draft
- W3C Verifiable Credentials Data Model v2.x

---

This policy is normative. All VIP credential issuance and presentation flows must conform to it.
