# TruScore Algorithm v1

**Status:** Working Draft  
**Protocol:** Veritas Identity Protocol (VIP)  
**Scale:** 0–1000 integer  
**Principles:** append-only events, dual-attested acts only, permanent hard penalties, anti-farming, Bayesian cold start

---

## 1. Definition

TruScore is a **derived** index computed from a passport’s verified event log.  
It is not a manually edited field. Anyone with the event stream should be able to recompute the same result for a given algorithm version.


| Symbol | Meaning |
|--------|---------|
| `S0` | Bayesian prior (cold start) |
| `v_e` | Base value for event type |
| `w_e` | Attestation quality weight |
| `δ_e(t)` | Time-decay factor |
| `λ_e` | Anti-farming / diversity factor |
| `Π_p(t)` | Non-decaying (or slow-decay) penalty load |
| `clip` | Bound to [0, 1000] |

**Algorithm version string:** `truscore-v1`

---

## 2. Eligible events

Only events that meet VIP attestation rules:

| Event type | Sign | Allowed |
|------------|------|---------|
| `job_completed` | + | Dual-attested escrow completion |
| `job_rating` | + | Client rating on a completed job |
| `skill_credential` | + | Verified issuer credential |
| `vouch` | + | Passport-to-passport vouch (capped) |
| `dispute_won` | + | Judge/protocol outcome |
| `dispute_lost` | − | Judge/protocol outcome |
| `policy_slash` | − | Protocol fraud/policy penalty |

**Not eligible:** self-reports, unverified reviews, transferable social metrics, deleted-account resets.

---

## 3. Parameters (v1 defaults)

### 3.1 Prior
- `S0 = 500`

### 3.2 Base values `v_e`

| Event type | v_e |
|------------|-----|
| `job_completed` (micro) | +8 |
| `job_completed` (standard) | +12 |
| `job_completed` (high) | +15 |
| `job_rating` (4–5 stars) | +3 |
| `job_rating` (3 stars) | +1 |
| `job_rating` (1–2 stars) | 0 (completion already counted; optional soft signal later) |
| `skill_credential` | +5 |
| `vouch` | +2 |
| `dispute_won` | +5 |
| `dispute_lost` | −35 |
| `policy_slash` | −150 |

Job value band (v1 heuristic by escrow amount USD equivalent):

- micro: `< $100`
- standard: `$100–$999`
- high: `≥ $1000`

### 3.3 Attestation weight `w_e`

| Attestation | w_e |
|-------------|-----|
| Dual human (client + worker) | 1.0 |
| Oracle + one party | 0.85 |
| Verified credential issuer only | 0.5 |
| Self | 0.0 |

### 3.4 Time decay `δ_e(t)`


| Symbol | Meaning |
|--------|---------|
| `S0` | Bayesian prior (cold start) |
| `v_e` | Base value for event type |
| `w_e` | Attestation quality weight |
| `δ_e(t)` | Time-decay factor |
| `λ_e` | Anti-farming / diversity factor |
| `Π_p(t)` | Non-decaying (or slow-decay) penalty load |
| `clip` | Bound to [0, 1000] |

**Algorithm version string:** `truscore-v1`

---

## 2. Eligible events

Only events that meet VIP attestation rules:

| Event type | Sign | Allowed |
|------------|------|---------|
| `job_completed` | + | Dual-attested escrow completion |
| `job_rating` | + | Client rating on a completed job |
| `skill_credential` | + | Verified issuer credential |
| `vouch` | + | Passport-to-passport vouch (capped) |
| `dispute_won` | + | Judge/protocol outcome |
| `dispute_lost` | − | Judge/protocol outcome |
| `policy_slash` | − | Protocol fraud/policy penalty |

**Not eligible:** self-reports, unverified reviews, transferable social metrics, deleted-account resets.

---

## 3. Parameters (v1 defaults)

### 3.1 Prior
- `S0 = 500`

### 3.2 Base values `v_e`

| Event type | v_e |
|------------|-----|
| `job_completed` (micro) | +8 |
| `job_completed` (standard) | +12 |
| `job_completed` (high) | +15 |
| `job_rating` (4–5 stars) | +3 |
| `job_rating` (3 stars) | +1 |
| `job_rating` (1–2 stars) | 0 (completion already counted; optional soft signal later) |
| `skill_credential` | +5 |
| `vouch` | +2 |
| `dispute_won` | +5 |
| `dispute_lost` | −35 |
| `policy_slash` | −150 |

Job value band (v1 heuristic by escrow amount USD equivalent):

- micro: `< $100`
- standard: `$100–$999`
- high: `≥ $1000`

### 3.3 Attestation weight `w_e`

| Attestation | w_e |
|-------------|-----|
| Dual human (client + worker) | 1.0 |
| Oracle + one party | 0.85 |
| Verified credential issuer only | 0.5 |
| Self | 0.0 |

### 3.4 Time decay `δ_e(t)`


**B. Velocity cap factor**

Let `g30` = sum of positive contributions in last 30 days **before** applying this event’s full value.  
Max positive gain per 30 days: `Gmax = 80`.

If adding this event’s raw positive contribution would exceed remaining room, scale it down:


Default if unknown: `λ_u = 1.0` during early rollout (or 0.75 if you want stricter).


Hard penalties ignore `λ_cp` / `λ_vel` reduction that would soften them; penalties apply at full strength (`λ_e = 1` for penalties).

### 3.6 Penalties `Π`


No time decay in v1.

---

## 4. Bands (UX only; not consensus-critical)

| Score | Band |
|-------|------|
| 0–199 | Restricted |
| 200–399 | New |
| 400–599 | Emerging |
| 600–749 | Established |
| 750–899 | Strong |
| 900–1000 | Exemplary |

---

## 5. Snapshot

Systems MAY issue a `TruScoreSnapshot` credential including:

- `score` (0–1000)
- `algorithm` = `truscore-v1`
- `asOf` timestamp
- `passportId` / `did`
- `eventCount`
- optional `band`

Snapshots are informational attestations of a computation, not a replacement for the event log.

---

## 6. Versioning

- Changing weights, half-lives, or eligibility **requires** a new algorithm id (`truscore-v1.1`, `truscore-v2`, …).
- Historical snapshots keep their original `algorithm` field.
- Governance MAY later parameterize weights; v1 ships fixed defaults.

---

## 7. Non-goals (v1)

- Graph PageRank over the whole network
- Transferable reputation
- Automatic score wipe on account recovery
- Counting unverified off-platform reviews

