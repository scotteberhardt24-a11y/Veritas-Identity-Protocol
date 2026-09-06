# VIP Deployments

## Status legend

- **Planned** — not yet deployed
- **Live** — deployed, verified, and in use
- **Deprecated** — do not use

---

## Polygon Amoy (Testnet) — Chain ID 80002

### VeritasTrustPassport (first live implementation)

| Field | Value |
|-------|--------|
| **Status** | **Live** |
| **Contract** | `VeritasTrustPassport` |
| **Address** | `0xA72B7F1492A2d8FF20d5886f6AD19267afa9b5DB` |
| **Explorer** | 
https://amoy.polygonscan.com/address/0xA72B7F1492A2d8FF20d5886f6AD19267afa9b5DB#code 
|
| **Verified** | Yes (Polygonscan source verified) |
| **Deployer / Admin / Minter / Oracle** | 
`0x728d344959D1Ba7A2AD45a824D6A7437D34De53b` |
| **Network** | Polygon Amoy |
| **Chain ID** | 80002 |
| **Date** | 2026-09 |

**Constructor args**

- `BASE_URI` — 
`https://veritasbackend.up.railway.app/api/passport/metadata/`
- `ADMIN_WALLET` — `0x728d344959D1Ba7A2AD45a824D6A7437D34De53b`
- `MINTER_WALLET` — `0x728d344959D1Ba7A2AD45a824D6A7437D34De53b`
- `ORACLE_WALLET` — `0x728d344959D1Ba7A2AD45a824D6A7437D34De53b`

**Notes**

- Soulbound ERC-721 Trust Passport aligned with the Veritas Identity 
Protocol.
- Mint entrypoint: `mintPassport(address wallet, string username, uint16 
initialScore, string metaURI)`.
- One passport per wallet (`walletToToken`).
- At least **2 wallets** have minted on this contract (visible on 
Polygonscan).

### Known test mints (Amoy)

| Token | Holder | Notes |
|-------|--------|--------|
| 1 | `0x728d344959D1Ba7A2AD45a824D6A7437D34De53b` | First mint |
| 2 | — | Second test mint on explorer |

---

## Polygon Mainnet — Chain ID 137

| Field | Value |
|-------|--------|
| **Status** | Planned |
| **Address** | — |
