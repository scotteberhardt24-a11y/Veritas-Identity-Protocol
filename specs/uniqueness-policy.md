# VIP Uniqueness & Nullifier Policy

**Version**: 0.9 Draft  
**Date**: August 2026

## 1. Purpose

This policy defines how uniqueness is enforced so that one biological human can hold only one primary VIP Passport for life.

## 2. Design Goals

- Strong Sybil resistance
- Privacy preservation (no PII shared with Veritas)
- No single point of failure
- Global accessibility with graceful degradation
- Support for multiple independent signals

## 3. Supported Providers (Ranked for VIP)

| Rank | Provider                  | Role                          | Notes |
|------|---------------------------|-------------------------------|-------|
| 1    | World ID (Orb)            | Preferred high-assurance      | Strongest pure uniqueness |
| 1    | Human Passport            | Best practical aggregator     | Excellent fallback & complement |
| 3    | Civic Pass                | Supporting uniqueness/liveness| Good multi-chain support |
| 4    | BrightID                  | No-biometric option           | Strong privacy |
| 5+   | Humanity Protocol, others | Emerging / optional           | Monitor maturity |

## 4. Activation Levels

| Level        | Minimum Requirements                                      | TruScore / Capability Impact      |
|--------------|-----------------------------------------------------------|-----------------------------------|
| **Full**     | World ID (Orb) **OR** high Human Passport score + hardware/passkey binding | Full weight, immediate high-value access |
| **Standard** | Civic / BrightID / medium Human Passport + liveness + passkey | Normal weight                    |
| **Provisional** | Basic on-device liveness + passkey only                 | Reduced weight + feature limits until upgraded |

## 5. Nullifier Handling

- Multiple independent nullifiers MUST be stored per passport
- Nullifiers are scoped to VIP actions (e.g., `vip-passport-mint`)
- The same human MUST produce the same nullifier for the same action
- Different providers produce unlinkable nullifiers
- Nullifier reuse for the same action MUST be rejected

## 6. Policy Rules

1. A high-assurance nullifier (World ID Orb preferred) SHOULD be required for Full activation.
2. No single provider SHALL be the sole uniqueness mechanism.
3. Users without access to Orb verification MUST still be able to obtain a Provisional or Standard passport.
4. Upgrading from Provisional → Standard → Full MUST be supported as additional signals are added.
5. Recovery MUST re-verify uniqueness against the original nullifier set.

## 7. Future Extensions

The policy is designed to accept new PoP providers without breaking existing passports. New providers can be added via governance or Foundation update with appropriate weighting.

---

This policy is normative for VIP implementations.
