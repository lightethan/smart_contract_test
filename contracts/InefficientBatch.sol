// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

// Gas-inefficient batch sender designed to be optimized by candidates.
contract InefficientBatch {
    mapping(address => uint256) public sentAmounts;

    function sendMany(address[] calldata recipients, uint256 amount) external payable {
        require(msg.value == recipients.length * amount, "wrong value");
        for (uint256 i = 0; i < recipients.length; i++) {
            sentAmounts[recipients[i]] += amount;
            payable(recipients[i]).transfer(amount);
        }
    }
}
