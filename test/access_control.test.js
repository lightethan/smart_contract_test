const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Access control tests (RoleTokenSale)", function () {
  it("RoleTokenSale allows price change if operator is uninitialized (bug)", async function () {
    const [owner, attacker] = await ethers.getSigners();
    const Token = await ethers.getContractFactory("OldToken");
    const token = await Token.deploy();
    await token.deployed();

    const TS = await ethers.getContractFactory("RoleTokenSale");
    const ts = await TS.deploy(token.address, 1);
    await ts.deployed();

    // Operator is address(0) by default; attacker should be able to call setPrice and succeed
    await ts.connect(attacker).setPrice(999);
    const price = await ts.price();
    expect(price).to.equal(999);
  });
});
