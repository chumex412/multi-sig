const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("MultiSig", function () {
  let owner: string, addr1: string, addr2: string;

  beforeEach(async function () {
    
  });

  describe("Deployment", function () {
    it("should set the deployer as the initial owner", async function () {
      
      [owner, addr1, addr2] = await ethers.getSigners();

      const MultiSig = await ethers.getContractFactory("MultiSig");
      const multiSig = await MultiSig.deploy("Owner1");
      await multiSig.deployed();

      const user = await multiSig.users(owner.address);
      expect(user.isOwner).to.be.true;
      expect(user.name).to.equal("Owner1");
    });
  });

})