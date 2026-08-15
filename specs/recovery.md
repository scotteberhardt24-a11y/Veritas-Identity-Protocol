# VIP Recovery Specification

**Version**: 0.9 Draft  
**Date**: August 2026

## 1. Purpose

Recovery allows a legitimate holder who has lost keys or control to regain the same lifetime passport without creating a new identity or erasing history.

## 2. Design Goals

- Possible but deliberately expensive and slow
- Multi-factor
- Preserves uniqueness nullifiers and full history
- Resistant to social engineering and coercion
- Transparent process

## 3. High-Level Flow

1. **Initiation**  
   Holder submits recovery request with:
   - New biometric / PoP proof matching original uniqueness set
   - New hardware / passkey binding
   - Optional social vouchers from high-TruScore holders
   - Proof of control of any remaining factors

2. **Time Delay**  
   A mandatory waiting period begins. Soft-freeze may be applied.

3. **Multi-party Authorization** (for high-value or contested cases)  
   Staked high-TruScore judge panel or Foundation process reviews evidence.

4. **Completion**  
   New controller keys are bound to the existing passport and nullifier set. History remains continuous.

## 4. Normative Requirements

- Recovery MUST NOT create a new uniqueness nullifier set
- Recovery MUST NOT erase or rewrite history
- At least two independent factors SHOULD be required
- A time delay MUST be enforced
- Soft-freeze SHOULD be available as an intermediate protective state
- All recovery events MUST be logged immutably

## 5. Edge Cases

- Complete loss of all factors → escalated review with higher scrutiny and longer delay
- Contested recovery → judge panel or governance process
- Suspected coercion → additional delays and notifications

## 6. Security Considerations

Recovery is one of the highest-risk operations. Implementations MUST rate-limit, monitor for abuse patterns, and make the process costly enough that it is unattractive for attackers.

---

This is a high-level specification. Production systems require detailed state machines, evidence formats, and judge selection rules.
