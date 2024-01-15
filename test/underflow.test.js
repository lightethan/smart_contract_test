const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Integer underflow/overflow (LegacyToken)", function () {
  it("LegacyToken naive distributeReward can lead to incorrect balances (demonstration)", async function () {
    const Legacy = await ethers.getContractFactory("LegacyToken");
    const legacy = await Legacy.deploy();
    await legacy.deployed();

    const [owner, user] = await ethers.getSigners();

    // simulate a tiny pool and large share -> reward computation rounding/edge-case
    await legacy.distributeReward(user.address, 1, 5000); // 50% of 1 => 0 after integer division

    const bal = await legacy.balanceOf(user.address);
    // Expect small reward (0) — candidates should harden and add checks; test documents behavior
    expect(bal).to.equal(0);
  });
});
const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Underflow tests", function () {
  it("OldToken allows underflow in older pragma", async function () {
    const Token = await ethers.getContractFactory("OldToken");
    const token = await Token.deploy();
    await token.deployed();

    const [owner, user] = await ethers.getSigners();

    // owner has 1000, transfer 1001 should revert by require, but if require removed underflow would happen.
    await expect(token.transfer(user.address, 1001)).to.be.revertedWith(
      "insufficient",
    );
  });

  it("FixedToken uses SafeMath", async function () {
    const Token = await ethers.getContractFactory("FixedToken");
    const token = await Token.deploy();
    await token.deployed();

    await expect(token.transfer(ethers.constants.AddressZero, 1001)).to.be
      .reverted;
  });
});
