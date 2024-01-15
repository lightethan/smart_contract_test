// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract TokenSale {
    IERC20 public token;
    address public owner;
    uint256 public price; // wei per token

    constructor(address _token, uint256 _price) {
        token = IERC20(_token);
        owner = msg.sender;
        price = _price;
    }

    function setPrice(uint256 _price) external {
        price = _price;
    }

    function buy(uint256 amount) external payable {
        require(msg.value == amount * price, "Wrong value");
        token.transfer(msg.sender, amount);
    }
}
