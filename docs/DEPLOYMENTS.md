# VIP Deployments

## Status legend
- **Planned** — not yet deployed
- **Live** — deployed and address published
- **Deprecated** — do not use

---

## Polygon Amoy (Testnet) — Chain ID 80002

### VeritasTrustPassport (first live implementation)

| Field | Value |
|-------|--------|
| **Status** | Pending deploy |
| **Contract** | `VeritasTrustPassport` |
| **Address** | _TBD — paste after successful deploy_ |
| **Explorer** | `https://amoy.polygonscan.com/address/TBD` |
| **Deployer** | `0x728d344959D1Ba7A2AD45a824D6A7437D34De53b` |
| **Network** | Polygon Amoy |
| **Date** | TBD |

**Notes**
- This is the first working on-chain implementation aligned with the Veritas Identity Protocol.
- Long-term target interface remains the minimal soulbound `IVIPPassport` described in `specs/passport-interface.md`.
- Mint flow: uniqueness check (World ID preferred; mock path for development) → backend mint → soulbound passport.

**Constructor args used (when deployed)**
- `BASE_URI` — metadata base URL
- `ADMIN_WALLET`
- `MINTER_WALLET`
- `ORACLE_WALLET`

---

## Polygon Mainnet — Chain ID 137

| Field | Value |
|-------|--------|
| **Status** | Planned |
| **Address** | — |

---

## How to update this file

After a successful Amoy deploy, replace `TBD` with:

1. Contract address  
2. Explorer link  
3. Deploy transaction hash (optional)  
4. Date  
5. Set **Status** to **Live**
