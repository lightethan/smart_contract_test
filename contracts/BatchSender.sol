// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract BatchSender {
    // naive: iterates and does external calls, reading storage inside loop
    function sendEther(address[] calldata recipients) external payable {
        uint256 per = msg.value / recipients.length;
        for (uint256 i = 0; i < recipients.length; i++) {
            payable(recipients[i]).transfer(per);
        }
    }
}
