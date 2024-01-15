// SPDX-License-Identifier: MIT
pragma solidity ^0.7.6;

// Legacy token compiled under 0.7.x with manual math and a reward function that
// can underflow in edge cases. Candidates should modernize and harden arithmetic.
contract LegacyToken {
    mapping(address => uint256) public balanceOf;

    constructor() public {
        balanceOf[msg.sender] = 1000000;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        require(balanceOf[msg.sender] >= amount, "insufficient");
        balanceOf[msg.sender] = balanceOf[msg.sender] - amount;
        balanceOf[to] = balanceOf[to] + amount;
        return true;
    }

    function distributeReward(address to, uint256 pool, uint256 shareBasisPoints) external {
        uint256 reward = (pool * shareBasisPoints) / 10000;
        balanceOf[to] = balanceOf[to] + reward;
        pool = pool - reward; // modifies local only but shows candidate flawed math
    }
}
