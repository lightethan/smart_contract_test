const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Advanced reentrancy scenario", function () {
  it("attacker should be able to reenter and drain vulnerable vault (failing by design)", async function () {
    const [deployer, attacker] = await ethers.getSigners();

    // deploy vulnerable vault
    const Vault = await ethers.getContractFactory("VulnerableVault");
    const vault = await Vault.deploy();
    await vault.deployed();

    // fund vault with initial liquidity
    await deployer.sendTransaction({
      to: vault.address,
      value: ethers.utils.parseEther("10"),
    });

    // deploy attacker
    const Att = await ethers.getContractFactory("AttackVault");
    const att = await Att.connect(attacker).deploy(vault.address);
    await att.deployed();

    // attacker deposits 1 ETH then triggers attack
    await att.connect(attacker).attack({ value: ethers.utils.parseEther("1") });

    const remaining = await ethers.provider.getBalance(vault.address);
    // Expect remaining to be less than initial — this test is expected to FAIL after candidate fixes
    expect(remaining).to.be.lt(ethers.utils.parseEther("9"));
  });
});
