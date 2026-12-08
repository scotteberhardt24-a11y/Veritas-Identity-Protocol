# VIP Architecture

The Veritas Identity Protocol is organized in layers. Each layer can evolve or be replaced without invalidating existing passports.

```mermaid
flowchart TB
    H["Holder (worker)"] -->|"controls keys"| DID["DID Layer: did:vip and Controlled Identifier Document"]
    DID --> NFT["On-chain Anchor: Soulbound Passport NFT"]
    UNQ["Uniqueness Layer: multi-provider nullifiers"] -->|"binds one or more nullifiers"| NFT
    ISS["Issuers and attesting parties"] -->|"dual-attested acts and credentials"| CRED["Credential Layer: W3C Verifiable Credentials"]
    CRED --> LOG["Append-only event log"]
    LOG --> TS["TruScore Engine: truscore-v1"]
    TS -->|"snapshot credential"| NFT
    CRED --> SD["Selective Disclosure: BBS and SD-JWT"]
    SD --> V["Verifier or platform"]
    REC["Recovery and Status System"] -.->|"rebinds controller keys, history preserved"| NFT
    LOG --> STORE["Storage and anchoring: hash commitments, IPFS or Arweave"]
```

## Reading the diagram

- **Privacy:** personal data stays off-chain. Only commitments, hashes, and attestations are anchored.
- **Truth-only scoring:** TruScore is derived from the event log; it is never edited directly.
- **Recovery:** changes who controls the passport, never the history or the nullifier set.
