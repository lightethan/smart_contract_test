const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Gas: InefficientBatch", function () {
  it("naive batch send is gas heavy for many recipients (demonstration)", async function () {
    const accounts = await ethers.getSigners();
    const addrs = accounts.slice(1, 21).map((a) => a.address); // 20 recipients

    const Batch = await ethers.getContractFactory("InefficientBatch");
    const batch = await Batch.deploy();
    await batch.deployed();

    const tx = await batch.sendMany(addrs, ethers.utils.parseEther("0.01"), {
      value: ethers.utils.parseEther("0.2"),
    });
    const receipt = await tx.wait();

    console.log("Gas used (naive):", receipt.gasUsed.toString());

    // For test harness, assert gasUsed is non-zero; this test is informative and expected to pass
    expect(receipt.gasUsed).to.be.gt(0);
  });
});
