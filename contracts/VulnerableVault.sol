// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

// Advanced vulnerable vault to test candidate ability to reason about reentrancy
// - supports deposits in ETH
// - supports a `withdrawAndClaimReward` which sends ETH and then credits a reward
// The vulnerable pattern: external call performed before updating internal accounting,
// plus a callback hook that allows nested reentrancy into withdraw paths.
contract VulnerableVault {
    mapping(address => uint256) public balances;
    mapping(address => uint256) public rewards;

    function deposit() external payable {
        require(msg.value > 0, "zero");
        balances[msg.sender] += msg.value;
    }

    function withdrawAndClaimReward() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "No balance");

        // Interaction: send principal first
        (bool sent, ) = msg.sender.call{value: bal}("");
        require(sent, "transfer failed");

        // Effects: update accounting AFTER external call (vulnerable)
        balances[msg.sender] = 0;

        // Compute and credit a small reward based on balance snapshot
        uint256 reward = bal / 100; // 1%
        rewards[msg.sender] += reward;
    }

    function vaultBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
