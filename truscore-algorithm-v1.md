# TruScore Algorithm v1

**Version:** 0.9.1 Working Draft  
**Date:** December 2026  
**Protocol:** Veritas Identity Protocol (VIP)  
**Algorithm id:** `truscore-v1`  
**Scale:** 0–1000 integer

**Principles:** append-only events, dual-attested acts only, permanent hard penalties, anti-farming, prior-anchored (Bayesian-style) cold start, time and consistency as first-class inputs.

---

## 1. Definition

TruScore is a **derived** index computed from a passport's verified event log. It is never a manually edited field. Anyone holding the event stream can recompute the same result for a given algorithm version.

| Symbol | Meaning |
|--------|---------|
| `S0` | Prior score for a new passport (cold start) |
| `v_e` | Base value of an event type |
| `w_e` | Attestation quality weight |
| `δ_e(t)` | Time-decay factor |
| `λ_cp`, `λ_vel`, `λ_u` | Anti-farming and activation factors |
| `P(t)` | Decayed, credited positive evidence |
| `κ` | Consistency multiplier |
| `Π` | Penalty load (non-decaying) |
| `K` | Saturation constant |

### 1.1 Master formula

```
Score(t) = clip( round( S0 + 500 · (1 − e^(−κ·P(t) / K)) − Π ), 0, 1000 )
```

- `S0 = 500`, `K = 400`
- `P(t) = Σ over positive events e of  δ_e(t) · c_e`, where `c_e` is the credited contribution (Section 4)
- `Π = Σ over negative events of |v_e|`, minus reversal offsets (Section 6); `Π` never goes below 0
- `clip` bounds the result to [0, 1000]

**Why saturation:** the exponential term gives diminishing returns, so 500 → 650 is quick, 800+ takes sustained verified work over years, and 1000 is a limit rather than a target. Penalties subtract linearly and are never softened.

**Decay and the prior:** positive evidence decays toward a floor, so an inactive passport drifts back toward `S0`, never below it because of inactivity alone. Hard penalties do not decay.

---

## 2. Eligible events

Only events meeting VIP attestation rules count.

| Event type | Sign | Requirement |
|------------|------|-------------|
| `job_completed` | + | Dual-attested escrow completion |
| `job_rating` | + | Client rating linked to a `job_completed` event (one per job) |
| `skill_credential` | + | Credential from a verified issuer |
| `vouch` | + | Passport-to-passport vouch (see 2.1) |
| `dispute_won` | + | Judge or protocol outcome |
| `dispute_lost` | − | Judge or protocol outcome |
| `policy_slash` | − | Protocol fraud or policy penalty |
| `dispute_reversed` | offset | Correction of an earlier `dispute_lost` (see Section 6) |
| `slash_reversed` | offset | Correction of an earlier `policy_slash` (see Section 6) |

**Not eligible:** self-reports, unverified reviews, transferable social metrics, off-platform ratings, account-deletion resets.

### 2.1 Vouch rules
- The voucher MUST have a TruScore of at least 600 at the time of the vouch.
- One vouch per voucher per subject.
- At most 5 vouches count toward a passport (maximum +10 raw).
- Vouches between passports that share a uniqueness nullifier cluster or a funding source MUST be weighted 0.

---

## 3. Parameters (v1 defaults)

### 3.1 Base values `v_e`

| Event type | v_e |
|------------|-----|
| `job_completed` (micro) | +8 |
| `job_completed` (standard) | +12 |
| `job_completed` (high) | +15 |
| `job_rating` (4–5 stars) | +3 |
| `job_rating` (3 stars) | +1 |
| `job_rating` (1–2 stars) | 0 (completion already counted) |
| `skill_credential` | +5 |
| `vouch` | +2 |
| `dispute_won` | +5 |
| `dispute_lost` | −35 |
| `policy_slash` | −150 |

Job value bands use the escrow amount in USD equivalent, **using the exchange rate recorded in the completion event** so recomputation is deterministic:

- micro: `< $100`
- standard: `$100–$999`
- high: `≥ $1000`

### 3.2 Attestation weight `w_e`

| Attestation | w_e |
|-------------|-----|
| Dual human (client + worker) | 1.0 |
| Oracle + one party | 0.85 |
| Verified credential issuer only | 0.5 |
| Self | 0.0 |

Events between linked parties (same nullifier cluster, shared funding source, or shared controller) MUST be assigned `w_e = 0`.

### 3.3 Time decay `δ_e(t)`

```
δ_e(t) = max( 0.25, 2^( −Δt / H_e ) )
```

`Δt` is the age of the event in days. The 0.25 floor means verified history never fully disappears: it is a lifetime record.

| Event type | Half-life `H_e` (days) |
|------------|------------------------|
| `job_completed` | 540 |
| `job_rating` | 365 |
| `skill_credential` | 730 |
| `vouch` | 365 |
| `dispute_won` | 540 |

Penalties do not decay (Section 5).

---

## 4. Credited contribution `c_e` (anti-farming)

For a positive event:

```
r_e = v_e · w_e · λ_cp · λ_u          (raw contribution)
c_e = r_e · λ_vel                     (credited contribution)
```

### 4.1 Counterparty diversity `λ_cp`
Let `k` be the number of prior positive events involving the same counterparty (passport, or verified payer identity hash for non-passport clients) in the trailing 365 days.

```
λ_cp = max( 0.1, 0.5^k )
```

The first job with a counterparty counts fully, the second at half, the third at a quarter, and so on. Repeat business still counts, but cannot be farmed.

### 4.2 Velocity cap `λ_vel`
Let `g30` be the sum of **credited** positive contributions (`c_e`, before time decay) in the 30 days before this event. Maximum positive gain per 30 days: `Gmax = 80`.

```
room   = max( 0, Gmax − g30 )
λ_vel  = min( 1, room / r_e )          (if r_e > 0)
```

Events are processed in canonical order: by timestamp, then by event id.

### 4.3 Activation level `λ_u`
Set by the uniqueness policy level in force when the event occurred.

| Activation level | λ_u |
|------------------|-----|
| Full | 1.0 |
| Standard | 0.9 |
| Provisional | 0.6 |

Upgrading activation applies to future events only. History is not rewritten.

### 4.4 Consistency multiplier `κ`
Rewards steady, continuous work over bursts.

```
M = number of distinct calendar months, within the trailing 12 months,
    containing at least one verified job_completed event
κ = 1 + 0.10 · min(1, M / 12)
```

`κ` ranges from 1.00 to 1.10.

---

## 5. Penalties `Π`

- Negative events apply at **full strength**: `w_e = 1`, `λ = 1`, `δ = 1`.
- No time decay in v1.
- `Π = Σ |v_e|` over negative events, less reversal offsets (Section 6), floored at 0.
- Penalties are not reduced by activation level, velocity cap, or counterparty factors.

---

## 6. Corrections without erasure

The event log is append-only. A wrongly issued penalty is **never deleted**. Instead, a later event offsets it:

- `dispute_reversed` references the original `dispute_lost` event and offsets `+35` of `Π`.
- `slash_reversed` references the original `policy_slash` event and offsets `+150` of `Π`.
- Reversals MUST be issued by a higher-quorum judge panel or protocol process than the original outcome, MUST cite the original event id, and MUST be permanently logged alongside it.
- The original event stays visible with its reversal linked, so the full history remains auditable.
- Reversals are not subject to the velocity cap.

---

## 7. Bands (UX only; not consensus-critical)

| Score | Band |
|-------|------|
| 0–299 | Restricted |
| 300–499 | Watch |
| 500–649 | Emerging |
| 650–799 | Established |
| 800–899 | Strong |
| 900–1000 | Exemplary |

**New label:** a passport with fewer than 3 verified completions displays "New" regardless of score. A fresh passport starts at 500.

---

## 8. Worked example

A passport starts at `S0 = 500`. Over 5 months it completes 10 standard jobs ($100–$999) for 10 different clients, dual-attested, under Full activation, and receives five 4–5 star ratings. Events are recent, so `δ ≈ 1` for illustration.

- Completions: `10 × 12 = 120`
- Ratings: `5 × 3 = 15`
- `P = 135` (no `λ_cp` or `λ_vel` reduction applies)
- `M = 5`, so `κ = 1 + 0.10 · 5/12 ≈ 1.042`
- `κP ≈ 140.6`
- `Score = 500 + 500 · (1 − e^(−140.6/400)) ≈ 500 + 148 = 648`

The passport then loses one dispute (`−35`): `Score ≈ 613`.

If that outcome is later reversed on review, a `dispute_reversed` event offsets the penalty and the score returns to about 648, with both events preserved in the log.

---

## 9. Determinism and conformance

- Implementations MUST process events in canonical order (timestamp, then event id).
- The reference implementation uses IEEE-754 binary64 arithmetic and rounds half up.
- Implementations MUST publish test vectors. Until a fixed-point profile is defined in a later version, results within ±1 of the reference vectors are considered conformant.

---

## 10. Snapshot

Systems MAY issue a `TruScoreSnapshot` credential including:

- `score` (0–1000)
- `algorithm` = `truscore-v1`
- `asOf` timestamp
- `passportId` / `did`
- `eventCount`
- optional `band`
- optional `eventLogRoot` (hash commitment to the event log used)

Snapshots are informational attestations of a computation, not a replacement for the event log.

---

## 11. Versioning

- Changing weights, half-lives, constants, or eligibility **requires** a new algorithm id (`truscore-v1.1`, `truscore-v2`, …).
- Historical snapshots keep their original `algorithm` field.
- Governance MAY later parameterize weights; v1 ships fixed defaults.

---

## 12. Non-goals (v1)

- Graph PageRank over the whole network
- Transferable reputation
- Automatic score wipe on account recovery
- Counting unverified off-platform reviews
