# did:vip Method Specification

**Version**: 0.9 Draft  
**Date**: August 2026

## 1. Method Name

`vip`

## 2. Method-Specific Identifier

A `did:vip` DID has the form:

```
did:vip:<network>:<method-specific-id>
```

Where:
- `<network>` identifies the primary anchoring network (e.g., `polygon`, `1`, `worldchain`)
- `<method-specific-id>` is a unique identifier derived from or bound to the uniqueness nullifier(s) and/or the soulbound token ID

## 3. Operations

### 3.1 Create
Creating a `did:vip` DID requires:
1. Successful uniqueness proof (see Uniqueness Policy)
2. Minting of the corresponding soulbound VIP Passport token
3. Generation of a Controlled Identifier Document containing at least:
   - Verification methods (classical + post-quantum preferred)
   - Authentication and assertionMethod relationships
   - Service endpoints for passport metadata, status, and recovery
   - Commitments to uniqueness nullifiers

### 3.2 Resolve
Resolution MUST return the current Controlled Identifier Document according to W3C DID Resolution algorithms.

### 3.3 Update
Updates are restricted to:
- Key rotation (under recovery or authenticated controller rules)
- Service endpoint changes
- Status updates (freeze / unfreeze)
- Addition of new verification methods

All updates MUST preserve the binding to the original uniqueness nullifiers.

### 3.4 Deactivate
Deactivation is extremely restricted and may only occur through the formal recovery process or Foundation governance under extraordinary circumstances. History remains queryable.

## 4. Controlled Identifier Document Requirements

The document MUST conform to W3C Controlled Identifiers / DID Core requirements and SHOULD include:

- `id`: the DID
- `verificationMethod`: array of verification methods (Multikey format recommended)
- `authentication`, `assertionMethod`, etc.
- `service`: endpoints for metadata, status lists, recovery
- Custom properties for nullifier commitments and passport token reference

## 5. Security Considerations

- The method MUST prevent creation of a second DID for the same uniqueness nullifier set
- Key rotation MUST NOT allow transfer of the passport identity
- Resolution MUST be resistant to replay and substitution attacks

## 6. Privacy Considerations

- Nullifier commitments SHOULD be designed to minimize correlation across contexts
- Selective disclosure is handled at the Verifiable Credential layer

---

This method specification is intended for registration in the W3C DID Methods registry.
