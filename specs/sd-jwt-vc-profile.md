# VIP SD-JWT-VC Profile

**Version**: 0.9.1  
**Date**: August 2026  
**Status**: Normative for Phase 1 implementations

## 1. Purpose

This document defines how the Veritas Identity Protocol (VIP) uses the **SD-JWT-based Verifiable Digital Credentials (SD-JWT VC)** profile for Phase 1 credential issuance and selective disclosure.

It sits under the broader Selective Disclosure Policy (`selective-disclosure.md`):

- **Phase 1**: SD-JWT-VC is the required practical format
- **Phase 2+**: BBS (`bbs-2023`) becomes the preferred mechanism; SD-JWT-VC remains supported for compatibility

## 2. Normative References

- IETF SD-JWT-based Verifiable Digital Credentials (`draft-ietf-oauth-sd-jwt-vc`)
- IETF Selective Disclosure for JWTs (SD-JWT)
- VIP Selective Disclosure Policy
- VIP Credential Schemas (`/schemas`)

## 3. Format Requirements

### 3.1 Media Type
VIP SD-JWT-VC credentials **MUST** use the media type:

```
application/dc+sd-jwt
```

### 3.2 Encoding
Credentials **MUST** be encoded as SD-JWT according to the SD-JWT specification.  
Support for JWS JSON Serialization is OPTIONAL.

### 3.3 Key Binding
- Credentials **SHOULD** include a `cnf` claim so that presentations can be bound to a holder key.
- When a verifier requires proof of possession, the holder **MUST** present a Key Binding JWT (KB-JWT) according to SD-JWT rules.

## 4. Required Claims

The following claims **MUST** be present in every VIP SD-JWT-VC:

| Claim | Description | Selectively Disclosable? |
|-------|-------------|---------------------------|
| `iss` | Issuer identifier (DID or HTTPS URI) | No |
| `vct` | Verifiable Credential Type (see Section 5) | No |
| `iat` | Issued-at timestamp | No (recommended) |
| `cnf` | Confirmation method (holder key) | No (when present) |

Validity claims (`exp` or equivalent) **SHOULD** be present when the credential has a defined lifetime.

## 5. Verifiable Credential Type (`vct`)

Every VIP credential **MUST** carry a `vct` value that uniquely identifies its type.

### 5.1 Recommended `vct` Values

| Credential Type              | Recommended `vct` value                                      |
|-----------------------------|--------------------------------------------------------------|
| Work History                | `https://veritas.example/credentials/work-history/v1`        |
| Skill Badge                 | `https://veritas.example/credentials/skill-badge/v1`         |
| TruScore Snapshot           | `https://veritas.example/credentials/truscore-snapshot/v1`   |
| Dispute Outcome             | `https://veritas.example/credentials/dispute-outcome/v1`     |
| Vouch                       | `https://veritas.example/credentials/vouch/v1`               |

> **Note**: Replace `veritas.example` with the final production domain / DID namespace when the protocol is productionized. The `vct` value SHOULD be stable across versions of the same logical type.

### 5.2 Type Metadata (Optional but Recommended)
Issuers **MAY** publish Type Metadata documents referenced by the `vct` value.  
When published, Type Metadata **SHOULD** include at least:
- Human-readable name and description
- Display hints useful for wallets
- JSON Schema or equivalent structure definition for the claims

## 6. Selective Disclosure Rules

### 6.1 Never Selectively Disclosable (Always Revealed)
- `iss`
- `vct`
- `iat` / `exp` (validity)
- `cnf` (when present)
- Subject identifier (the VIP DID of the holder)
- Credential status reference (when present)

### 6.2 Selectively Disclosable
All other claims **MAY** be made selectively disclosable, including but not limited to:
- Job details (title, category, milestones, amounts)
- Skill name, level, verification method
- Numeric TruScore value and breakdowns
- Dispute summaries and outcomes
- Vouch strength and related metadata

### 6.3 Holder Presentation Rules
- A holder **MUST** be able to generate a presentation that discloses only a subset of the selectively disclosable claims.
- A holder **SHOULD** include a Key Binding JWT when the verifier requests proof of possession.
- Presentations **MUST** remain verifiable under the SD-JWT and SD-JWT-VC validation rules.

## 7. Mapping to Existing VIP Schemas

The JSON examples in `/schemas` remain the logical data model.  
When issuing an SD-JWT-VC, the issuer maps those fields into the SD-JWT payload and decides which of them are placed in Disclosures.

Example mapping intent:

- `WorkHistoryCredential` → `vct` = work-history type + claims for job, client, outcome, etc.
- `TruScoreSnapshot` → `vct` = truscore-snapshot type + claims for score, activity, disputes, etc.

## 8. Issuer & Verifier Requirements (Phase 1)

**Issuer**
- MUST produce valid SD-JWT-VC credentials conforming to this profile
- MUST use stable `vct` values
- MUST keep mandatory claims outside selective disclosure

**Verifier**
- MUST be able to validate an SD-JWT-VC presentation according to SD-JWT + this profile
- MUST reject presentations that hide mandatory claims
- SHOULD support Key Binding verification when `cnf` is present

**Holder**
- MUST be able to selectively disclose claims
- SHOULD support Key Binding JWTs

## 9. Relationship to BBS and Future Work

- This profile is the **required** Phase 1 path.
- BBS (`bbs-2023`) remains the **preferred** long-term selective disclosure mechanism (see `selective-disclosure.md`).
- Implementations MAY issue the same logical credential in both formats during a transition period.
- Future versions of this document may add guidance for simultaneous SD-JWT-VC + BBS issuance.

## 10. Security & Privacy Notes

- SD-JWT presentations have weaker unlinkability properties than BBS-derived proofs. Implementers MUST document this when SD-JWT-VC is used for high-privacy use cases.
- Holders SHOULD be given clear UI control over which claims are released.
- Status checking (revocation / freeze) SHOULD be performed when a status mechanism is present.

---

This profile is normative for VIP Phase 1 credential issuance and presentation using SD-JWT-VC.
