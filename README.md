# Veritas Identity Protocol (VIP)

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Working%20Draft%20v0.9-orange.svg)]()
[![DID 
Method](https://img.shields.io/badge/DID-did%3Avip-blueviolet.svg)]()
[![GitHub](https://img.shields.io/badge/GitHub-Veritas--Identity--Protocol-blue?logo=github)](https://github.com/scotteberhardt24-a11y/Veritas-Identity-Protocol)

**One Badge. Any Job. Everywhere.**

> An open protocol for lifetime, soulbound, truth-only professional 
identity.

**Version:** 0.9 Working Draft  
**Date:** August 2026  
**Status:** Open Standard Candidate

---

## Overview

The **Veritas Identity Protocol (VIP)** defines a portable, 
privacy-preserving Trust Passport that follows a worker across any 
platform.

It is designed to become infrastructure-grade professional identity — the 
equivalent of HTTPS for security or DIDs for decentralized identity.

Key properties:
- **One human → one passport for life**
- **Append-only history** (negative events are permanent)
- **Truth-only** (only dual-attested real acts increase trust)
- **Selective disclosure** by default
- **Worker-owned** via cryptographic control + soulbound token

---

## Core Principles

1. One human can hold only one primary VIP Passport for life
2. History is append-only — negative events cannot be erased
3. Only dual-attested or oracle-verified acts may increase trust
4. Time and continuous consistency are first-class inputs
5. Privacy by default through selective disclosure
6. The worker owns their identity and reputation data
7. The protocol is an open standard first; commercial applications second
8. Cryptographic agility and post-quantum readiness are required

---

## Repository Structure

```text
├── specs/                          # Protocol specifications
│   ├── vip-core.md                 # Core normative specification
│   ├── did-vip-method.md           # did:vip method definition
│   ├── passport-interface.md       # Soulbound passport interface
│   ├── uniqueness-policy.md        # One-human enforcement rules
│   ├── truscore-principles.md      # How TruScore is calculated
│   ├── recovery.md                 # Recovery specification
│   ├── security-considerations.md  # Threat model summary
│   ├── implementation-roadmap.md   # Phased implementation plan
│   └── pop-matrix.md               # Weighted Proof-of-Personhood 
matrix
├── schemas/                        # Example Verifiable Credentials
├── contracts/                      # Solidity interface 
(IVIPPassport.sol)
├── docs/                           # One-page summary & instructions
└── LICENSE                         # Apache 2.0
