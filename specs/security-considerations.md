# VIP Security Considerations

**Version**: 0.9 Draft  
**Date**: August 2026

## 1. Threat Model Summary

VIP must resist:

- Sybil attacks (multiple passports per human)
- Transfer or sale of reputation
- Burn-and-remint / reset attacks
- Biometric spoofing
- Behavioral mimicry
- Collusion and review farming
- Key theft and unauthorized recovery
- Quantum attacks on classical cryptography
- Chain-level failures
- Correlation and privacy leaks

## 2. Defenses by Layer

**Uniqueness**  
Multi-provider nullifiers + time + behavioral continuity. No single provider is sufficient alone.

**Soulbound Property**  
Non-transferable, non-burnable by default. TokenId bound to nullifiers.

**Cryptography**  
Hybrid classical + post-quantum keys for new passports. Agility for future upgrades.

**Selective Disclosure**  
BBS preferred for unlinkability; SD-JWT for compatibility. Mandatory claims never disclosable.

**Recovery**  
Multi-factor + time delay + optional staked judges. Expensive by design.

**Behavioral**  
Privacy-preserving continuity vector detects anomalies after theft or takeover.

**Status System**  
Soft-freeze and hard-freeze provide graceful degradation instead of permanent destruction.

## 3. Residual Risks

- Orb availability limits global reach of the strongest uniqueness signal
- Advanced deepfakes may challenge some liveness systems over time
- Social recovery can be targeted by sophisticated coercion
- Quantum computers will eventually require full migration of classical keys

## 4. Recommendations

- Always combine multiple uniqueness signals
- Prefer on-chain verification for minting where feasible
- Conduct regular third-party audits
- Maintain a public bug bounty
- Design for cryptographic agility from day one
- Monitor for novel attack patterns as AI capabilities advance

## 5. Privacy Considerations

- Veritas never receives raw biometric data from World ID or similar providers
- Nullifiers are action-scoped and designed to be unlinkable across contexts
- Selective disclosure minimizes data shared with verifiers
- Full history remains under subject control

---

This document should be expanded into a full formal threat model before mainnet launch.
