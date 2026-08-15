# TruScore Calculation Principles

**Version**: 0.9 Draft  
**Date**: August 2026

## 1. Purpose

TruScore is the numerical expression of professional trust derived exclusively from verified real-world acts. It is designed to be portable, difficult to game, and resistant to reset or transfer.

## 2. Core Rules

1. **Only verified acts count**  
   Self-reported reputation has zero weight. Only dual-attested completed work, verified skill badges, and approved oracle events may increase score.

2. **Append-only history**  
   Negative events (lost disputes, fraud flags) are permanent and weighted.

3. **Time is a first-class input**  
   Passport age and continuous consistent activity increase trust weight. Rapid farming is rate-limited.

4. **Rate limits and ceilings**  
   Score growth is subject to hard rate limits based on verified volume and calendar time.

5. **Behavioral continuity**  
   Privacy-preserving behavioral signals may dampen score or trigger review if large anomalies are detected.

6. **Social vouching**  
   High-TruScore holders may stake reputation to vouch. Vouch weight decays if the vouchee later fails.

7. **No resets**  
   A new passport starts near zero. History cannot be deleted or restarted.

## 3. Inputs (High Level)

Positive:
- Dual-attested completed jobs (volume, quality, category)
- Verified skill badges
- Staked social vouches
- Passport age and consistency

Negative:
- Lost disputes
- Fraud / anomaly flags
- Broken vouches

## 4. Design Goals

- Deterministic or near-deterministic from verified inputs
- Difficult to farm or buy
- Fair to both new and long-term workers
- Compatible with selective disclosure (“TruScore ≥ 750”, “≥ 40 completed jobs in category X”, etc.)

## 5. Transparency

The methodology (categories of inputs and high-level weighting principles) SHOULD be public. Exact production weights may be adjusted via governance but the principles remain fixed.

---

This document defines the normative principles. Exact scoring formulas are implementation details that must remain consistent with these principles.
