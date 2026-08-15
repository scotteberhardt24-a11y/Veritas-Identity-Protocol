// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

/**
 * @title IVIPPassport
 * @notice Interface for the Veritas Identity Protocol Soulbound Passport
 * @dev Draft interface — production implementations must add access control,
 *      reentrancy guards, and full event coverage.
 */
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
