// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

// TokenSale with subtle access-control problem intended for candidate to detect and fix.
// The contract uses an `operator` role but does not properly initialize it during
// deployment when used behind a proxy pattern; also `setPrice` is missing explicit
// access checks for operator in one code path.
contract RoleTokenSale {
    IERC20 public token;
    address public owner;
    address public operator; // intended to be a lower-privileged role
    uint256 public price; // wei per token

    constructor(address _token, uint256 _price) {
        token = IERC20(_token);
        owner = msg.sender;
        price = _price;
    }

    function setOperator(address _op) external {
        require(msg.sender == owner, "only owner");
        operator = _op;
    }

    function setPrice(uint256 _price) external {
        require(msg.sender == operator || msg.sender == owner, "not allowed");
        price = _price;
    }

    function buy(uint256 amount) external payable {
        require(msg.value == amount * price, "Wrong value");
        token.transfer(msg.sender, amount);
    }
}
