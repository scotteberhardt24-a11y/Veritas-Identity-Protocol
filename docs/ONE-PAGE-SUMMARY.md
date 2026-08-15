# Veritas Identity Protocol (VIP) — One-Page Summary

**Version 0.9 | August 2026**

---

## What It Is

VIP is an open protocol for a **lifetime, soulbound, truth-only professional identity**.  
One human gets one passport for life. The passport can only accumulate real, verified work. It cannot be transferred, sold, reset, or faked.

**Tagline**: One Badge. Any Job. Everywhere.

---

## Core Idea

Replace fragmented reputation systems (Upwork scores, LinkedIn endorsements, etc.) with a single portable, blockchain-anchored Trust Passport that follows the worker and can be selectively disclosed to any platform or employer.

---

## Key Properties

| Property              | Description                                      |
|-----------------------|--------------------------------------------------|
| **Soulbound**         | Non-transferable, non-burnable by default        |
| **One per human**     | Enforced by multi-provider uniqueness nullifiers |
| **Truth-only**        | Only dual-attested real acts increase trust      |
| **Append-only**       | History (including negatives) cannot be erased   |
| **Privacy-first**     | Selective disclosure (BBS + SD-JWT)              |
| **Portable**          | Works across any platform via open standard      |
| **Quantum-ready**     | Hybrid post-quantum keys for new passports       |

---

## Main Components

1. **`did:vip`** — Decentralized Identifier method  
2. **Soulbound Passport** — On-chain anchor (Polygon primary)  
3. **Uniqueness Layer** — World ID (preferred) + Human Passport + others  
4. **Verifiable Credentials** — Work history, skill badges, TruScore snapshots  
5. **TruScore Engine** — Score derived only from verified acts + time  
6. **Recovery System** — Multi-factor, deliberate, history-preserving  

---

## How Trust Is Built

- Only completed, dual-attested jobs raise TruScore  
- Time and consistency matter  
- Lost disputes permanently lower trust  
- Skill badges require real verification  
- Social vouches carry weight only when staked by high-score holders  

---

## Current Status

Working Draft 0.9 — ready for open-source publication, reference implementation, and standardization path (W3C DID Methods + potential ERC).

---

## Next Steps for the Project

1. Publish this package publicly  
2. Implement Phase 1 MVP (mint + selective disclosure)  
3. Integrate World ID + Human Passport  
4. Register `did:vip` method  
5. Form Veritas Foundation to steward the open standard  

---

**One Badge. Any Job. Everywhere.**
