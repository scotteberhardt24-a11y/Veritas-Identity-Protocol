# VIP Soulbound Passport — Interface Specification

**Version**: 0.9 Draft  
**Date**: August 2026

## 1. Overview

The VIP Passport is a non-transferable, non-burnable (by default) soulbound token that serves as the on-chain anchor for a professional identity.

It builds on concepts from ERC-5192 (Minimal Soulbound NFTs) and ERC-5484 (Consensual Soulbound Tokens).

## 2. Interface (Solidity Draft)

```solidity
// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

interface IVIPPassport {
    /// @notice Returns whether the token is locked (soulbound)
    function locked(uint256 tokenId) external view returns (bool);

    /// @notice Mint a new VIP Passport after uniqueness verification
    /// @param to The address that will control the passport
    /// @param uniquenessCommitment Commitment to the primary nullifier set
    /// @param did The associated did:vip identifier
    /// @param metadataURI URI pointing to immutable metadata / history root
    function mint(
        address to,
        bytes32 uniquenessCommitment,
        string calldata did,
        string calldata metadataURI
    ) external returns (uint256 tokenId);

    /// @notice Returns the current status of a passport
    /// 0 = active, 1 = soft-frozen, 2 = hard-frozen
    function status(uint256 tokenId) external view returns (uint8);

    /// @notice Freeze a passport (restricted callers)
    function freeze(uint256 tokenId, uint8 level) external;

    /// @notice Initiate recovery process
    function initiateRecovery(uint256 tokenId, bytes calldata proof) external;

    /// @notice Complete recovery and rotate controller
    function completeRecovery(
        uint256 tokenId,
        address newController,
        bytes calldata multiPartyAuthorization
    ) external;

    /// @notice Returns the uniqueness commitment for a passport
    function uniquenessCommitment(uint256 tokenId) external view returns (bytes32);

    // Events
    event PassportMinted(
        uint256 indexed tokenId,
        address indexed owner,
        bytes32 uniquenessCommitment,
        string did
    );

    event StatusChanged(uint256 indexed tokenId, uint8 oldStatus, uint8 newStatus);

    event RecoveryInitiated(uint256 indexed tokenId);

    event RecoveryCompleted(uint256 indexed tokenId, address newController);
}
```

## 3. Normative Requirements

- After mint, `locked(tokenId)` MUST return `true`
- `transferFrom`, `safeTransferFrom`, `approve`, and `setApprovalForAll` MUST revert
- Burn functionality MUST be disabled or restricted to the formal recovery path only
- Metadata URI SHOULD point to content-addressed storage (IPFS/Arweave)
- The contract SHOULD support multi-chain commitment anchoring

## 4. Minting Preconditions

Minting MUST only succeed after:
1. Valid uniqueness proof according to the Uniqueness Policy
2. Binding of at least one high-assurance nullifier (preferred) or approved alternative set

## 5. Status Semantics

- **0 (Active)**: Normal operation
- **1 (Soft-frozen)**: Visible but restricted from high-value actions
- **2 (Hard-frozen)**: Severely restricted; recovery required

---

This interface is a draft. Production implementations MUST add access control, reentrancy guards, and event completeness.
