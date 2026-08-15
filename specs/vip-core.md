# Veritas Identity Protocol (VIP) — Core Specification

**Version**: 0.9 Working Draft  
**Date**: August 2026  
**Status**: Open Standard Candidate

## 1. Introduction

The Veritas Identity Protocol (VIP) defines a lifetime, soulbound, truth-only professional identity system. It enables a portable Trust Passport that can be verified across platforms while preserving privacy through selective disclosure.

VIP is designed to become infrastructure: the professional identity equivalent of HTTPS or DIDs.

## 2. Terminology

- **VIP Passport**: The soulbound professional identity token + associated Controlled Identifier Document and credentials.
- **TruScore**: The numerical trust metric derived exclusively from verified acts.
- **Nullifier**: A deterministic, privacy-preserving identifier used to enforce uniqueness for a given action/context.
- **Verified Act**: A dual-attested or oracle-verified real-world professional event (completed job, skill verification, etc.).
- **Selective Disclosure**: The ability to reveal only a subset of claims while cryptographically proving the validity of the whole credential.

## 3. Core Axioms (Normative)

1. A single biological human MUST be able to hold at most one primary VIP Passport for life.
2. The history of a VIP Passport MUST be append-only. Negative events MUST NOT be erasable.
3. Only dual-attested or trusted-oracle-verified acts MAY increase TruScore or award skill badges.
4. Time and continuous behavioral consistency MUST be first-class inputs to trust calculations.
5. Selective disclosure MUST be supported for all non-mandatory claims.
6. The subject MUST retain cryptographic control of the passport.
7. The protocol MUST support cryptographic agility, including post-quantum algorithms for new keys.
8. No single uniqueness provider, chain, or biometric modality SHALL be a single point of failure.

## 4. Architecture

VIP consists of the following layers:

1. **DID Layer** — `did:vip` method and Controlled Identifier Documents
2. **On-chain Anchor** — Soulbound Passport NFT
3. **Uniqueness Layer** — Multi-provider nullifiers (World ID preferred primary)
4. **Credential Layer** — W3C Verifiable Credentials (Data Model v2.x)
5. **Selective Disclosure Layer** — BBS (primary) + SD-JWT (secondary)
6. **TruScore Engine** — Deterministic scoring from verified acts
7. **Recovery & Status System**
8. **Storage & Anchoring** — Multi-chain commitments + decentralized storage (IPFS/Arweave)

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
- New keys MUST support post-quantum algorithms in hybrid mode
- The protocol MUST allow algorithm upgrades without invalidating existing passports

## 6. Extensibility

VIP is designed with explicit extension points for:
- New uniqueness / PoP providers
- New biometric or hardware binding methods
- New selective disclosure suites (including future post-quantum SD suites)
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

---

This document is normative for the core protocol. Detailed method, interface, and policy specifications are provided in companion documents.
