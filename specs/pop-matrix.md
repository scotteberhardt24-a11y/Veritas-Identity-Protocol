# Weighted PoP Provider Matrix for VIP

**Version**: 0.9  
**Date**: August 2026

## Scoring Criteria & Weights

| Criterion                        | Weight | Rationale |
|----------------------------------|--------|---------|
| Uniqueness Assurance             | 25%    | Core lifetime one-human requirement |
| Privacy & Data Minimization      | 20%    | No PII to Veritas; ZK/nullifier friendly |
| Scalability & Accessibility      | 15%    | Must work for global gig workers |
| Integration Ease & Maturity      | 15%    | SDKs, on-chain support, production readiness |
| Regulatory & Reputational Risk   | 10%    | Biometric scrutiny and public perception |
| Decentralization / Resilience    | 10%    | Avoid single points of failure |
| Cost & Friction for Users        | 5%     | Low friction improves adoption |

**Scale**: 1–10 (10 = ideal for VIP)

## Weighted Scores

| Provider                  | Uniqueness | Privacy | Scalability | Integration | Reg Risk | Decentralization | Cost/Friction | **Weighted Total** | Rank |
|---------------------------|------------|---------|-------------|-------------|----------|------------------|---------------|--------------------|------|
| Human Passport            | 7.0        | 7.5     | 9.0         | 9.0         | 8.5      | 7.5              | 9.0           | **7.93**           | 1    |
| World ID (Orb)            | 9.5        | 8.5     | 6.5         | 8.5         | 5.5      | 6.0              | 6.0           | **7.85**           | 1    |
| Civic Pass                | 7.5        | 7.0     | 8.0         | 8.0         | 7.5      | 6.5              | 7.5           | **7.40**           | 3    |
| BrightID                  | 6.0        | 9.0     | 5.5         | 6.5         | 9.0      | 8.5              | 8.5           | **7.15**           | 4    |
| Humanity Protocol (Palm)  | 8.0        | 8.0     | 6.0         | 6.0         | 6.5      | 6.5              | 6.0           | **6.95**           | 5    |
| Proof of Humanity         | 6.5        | 5.5     | 4.5         | 5.5         | 7.0      | 8.0              | 5.0           | **5.95**           | 6    |
| Humanode                  | 7.5        | 7.0     | 5.0         | 5.0         | 6.0      | 6.0              | 5.5           | **6.15**           | —    |
| Idena                     | 5.5        | 9.0     | 5.0         | 4.5         | 8.5      | 7.5              | 6.0           | **6.35**           | —    |

## Recommended Usage in VIP

- **Primary high-assurance**: World ID (Orb)
- **Best practical complement / fallback**: Human Passport
- **Strong supporting options**: Civic Pass, BrightID
- **Policy**: Multi-provider. Full activation prefers World ID or high Human Passport + hardware binding. Never rely on a single provider.

## Notes

Scores are judgment-based on publicly available information as of August 2026 and oriented specifically toward VIP’s lifetime uniqueness + privacy requirements. They should be revisited as the landscape evolves.
