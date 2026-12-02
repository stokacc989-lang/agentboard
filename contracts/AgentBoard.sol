// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title AgentBoard — Agent ID-gated daily check-in board
/// @notice Built for the Binance Agent ID Hackathon (18 Nov – 9 Dec 2026).
/// @notice Real use case: a public, on-chain activity board for Agent ID
///         holders (free-mint / agentic hunters). Only addresses holding an
///         Agent ID (SPACE ID Agent ID, ERC-721, non-transferable) can check
///         in. One check-in per address per 24h — no farming, no owner, no
///         fees, no token, no approvals. Read-only board for everyone.
/// @dev No owner / no admin functions at all, so there are no owner
///      permissions to disclose. Agent ID contract is the official one
///      published in the Binance hackathon announcement:
///      0x60b9262456de011f7d15a54cdd8c48baaa8b022f (BNB Chain).
interface IAgentID {
    function balanceOf(address account) external view returns (uint256);
}

contract AgentBoard {
    IAgentID public constant AGENT_ID =
        IAgentID(0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F);

    uint256 public constant CHECKIN_COOLDOWN = 1 days;

    uint256 public totalCheckIns;
    uint256 public uniqueCheckers;

    mapping(address => uint256) public checkInCount;
    mapping(address => uint256) public lastCheckIn;

    event CheckIn(
        address indexed user,
        uint256 indexed count,
        uint256 timestamp
    );

    /// @notice Check in for today. Requires the caller to hold an Agent ID.
    /// @dev One check-in per 24h per address (prevents tx-count farming).
    function checkIn() external {
        require(
            AGENT_ID.balanceOf(msg.sender) > 0,
            "AgentBoard: caller holds no Agent ID"
        );
        require(
            block.timestamp >= lastCheckIn[msg.sender] + CHECKIN_COOLDOWN,
            "AgentBoard: already checked in today"
        );
        if (checkInCount[msg.sender] == 0) {
            uniqueCheckers += 1;
        }
        checkInCount[msg.sender] += 1;
        lastCheckIn[msg.sender] = block.timestamp;
        totalCheckIns += 1;
        emit CheckIn(msg.sender, checkInCount[msg.sender], block.timestamp);
    }

    /// @notice Convenience read: does this address hold an Agent ID?
    function hasAgentId(address account) external view returns (bool) {
        return AGENT_ID.balanceOf(account) > 0;
    }

    /// @notice Seconds until this address can check in again (0 = now).
    function nextCheckInIn(address account) external view returns (uint256) {
        uint256 next = lastCheckIn[account] + CHECKIN_COOLDOWN;
        if (block.timestamp >= next) return 0;
        return next - block.timestamp;
    }
}
