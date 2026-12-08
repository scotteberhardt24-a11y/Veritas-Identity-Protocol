# Veritas Identity Protocol (VIP) — Core Specification

**Version:** 0.9.1 Working Draft  
**Date:** December 2026  
**Status:** Open Standard Candidate

## 1. Introduction

The Veritas Identity Protocol (VIP) defines a lifetime, soulbound, truth-only professional identity system. It enables a portable Trust Passport that can be verified across platforms while preserving privacy through selective disclosure.

VIP aims to serve as a common, open identity layer for professional work, building on established standards such as W3C DIDs and Verifiable Credentials.

## 2. Terminology

- **VIP Passport:** The soulbound professional identity token plus its associated Controlled Identifier Document and credentials.
- **TruScore:** The numerical trust metric derived exclusively from verified acts (see `truscore-algorithm-v1.md`).
- **Nullifier:** A deterministic, privacy-preserving identifier used to enforce uniqueness for a given action or context.
- **Verified Act:** A dual-attested or oracle-verified real-world professional event (completed job, skill verification, etc.).
- **Selective Disclosure:** The ability to reveal only a subset of claims while cryptographically proving the validity of the whole credential.
- **Correction Event:** A later, append-only event that offsets an earlier erroneous event without deleting it.

## 3. Core Axioms (Normative)

1. The protocol MUST enforce at most one primary VIP Passport per verified uniqueness set (the set of uniqueness nullifiers bound to a holder). The strength of the one-human guarantee depends on the uniqueness providers in use; Passports at Provisional activation carry reduced weight and limited capability until upgraded (see `uniqueness-policy.md`).
2. The history of a VIP Passport MUST be append-only. Negative events MUST NOT be erasable. Erroneous outcomes MAY be offset by Correction Events that reference and preserve the original event.
3. Only dual-attested or trusted-oracle-verified acts MAY increase TruScore or award skill badges.
4. Time and continuous behavioral consistency MUST be first-class inputs to trust calculations.
5. Selective disclosure MUST be supported for all non-mandatory claims.
6. The subject MUST retain cryptographic control of the passport.
7. The protocol MUST support cryptographic agility. New keys SHOULD support post-quantum algorithms in hybrid mode.
8. No single uniqueness provider, chain, or biometric modality SHALL be a single point of failure.
9. Personal data MUST NOT be stored on-chain. Only commitments, hashes, and attestations MAY be anchored on-chain.

## 4. Architecture

VIP consists of the following layers (see `diagrams/architecture.md`):

1. **DID Layer** — `did:vip` method and Controlled Identifier Documents
2. **On-chain Anchor** — Soulbound Passport NFT
3. **Uniqueness Layer** — Multi-provider nullifiers (World ID preferred primary)
4. **Credential Layer** — W3C Verifiable Credentials (Data Model v2.x)
5. **Selective Disclosure Layer** — BBS (primary) and SD-JWT (secondary)
6. **TruScore Engine** — Deterministic scoring from verified acts
7. **Recovery & Status System**
8. **Storage & Anchoring** — Multi-chain commitments and decentralized storage (IPFS/Arweave)

## 5. High-Level Requirements

### 5.1 Passport
- MUST be non-transferable after mint
- MUST be non-burnable by holder or issuer under normal conditions
- MUST support soft-freeze and hard-freeze states
- MUST bind to one or more uniqueness nullifiers

### 5.2 Uniqueness
- MUST support at least one high-assurance nullifier (World ID Orb preferred)
- MUST support multiple independent nullifiers
- MUST define activation levels (Full / Standard / Provisional)

### 5.3 Credentials
- MUST conform to W3C Verifiable Credentials Data Model v2.x
- MUST support selective disclosure
- Mandatory claims (issuer, validity period, type, subject, status) MUST NOT be selectively disclosable

### 5.4 Cryptography
- The protocol MUST allow algorithm upgrades without invalidating existing passports
- New keys SHOULD support post-quantum algorithms in hybrid mode
- Note: BBS is not post-quantum. Post-quantum selective disclosure suites are an extension point (Section 6), and implementations should plan to adopt them as they mature.

### 5.5 Corrections
- Correction Events MUST cite the original event and MUST be permanently logged alongside it
- Correction Events MUST require a higher-assurance process than the original outcome (for example, a larger judge quorum)

## 6. Extensibility

VIP is designed with explicit extension points for:

- New uniqueness / PoP providers
- New biometric or hardware binding methods
- New selective disclosure suites (including post-quantum suites)
- AI-agent subjects (clearly marked)
- Additional credential types

## 7. Governance

The open protocol is intended to be stewarded by a non-profit Veritas Foundation. The commercial application layer remains separate.

## 8. References

- W3C Decentralized Identifiers (DIDs) v1.0 / v1.1
- W3C Verifiable Credentials Data Model v2.0 / v2.1
- W3C Controlled Identifiers
- ERC-5192, ERC-5484 (soulbound concepts)
- World ID Protocol
- Selective Disclosure for JWTs (SD-JWT)
- Data Integrity BBS Cryptosuites
