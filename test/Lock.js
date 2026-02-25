const {
  time,
  loadFixture,
} = require("@nomicfoundation/hardhat-toolbox/network-helpers");
const { anyValue } = require("@nomicfoundation/hardhat-chai-matchers/withArgs");
const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Lock", function () {

  let reenterancy;
  let attake;

  this.beforeEach(async () => {

    const Reenterancy = await ethers.getContractFactory("Reenterancy");
    reenterancy = await Reenterancy.deploy();
    await reenterancy.waitForDeployment();

    console.log("Reenterancy deployed to:", reenterancy.target);

    const Attake = await ethers.getContractFactory("Attake");
    attake = await Attake.deploy(reenterancy.target);
    await attake.waitForDeployment();

    console.log("Attake deployed to:", attake.target);
    

  })

  it("should hello" , async () => {
    const [owner , user1 , user2] = await ethers.getSigners();

    await reenterancy.deposit({value: ethers.parseEther("10")});
    try {
       await attake.attakeConterct({value: ethers.parseEther("1")});
    } catch (error) {
      console.error("Error during attack:", error);
    }
    console.log("Balance of reenterancy contract:", await ethers.provider.getBalance(reenterancy.target));
    console.log("Balance of attake contract:", await ethers.provider.getBalance(attake.target));
  })

});
