// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

// Uncomment this line to use console.log
import "hardhat/console.sol";

contract Reenterancy {
  

    mapping (address => bool) userDeposites;

    constructor() {}

    function deposit() public payable {
        require(msg.value > 0 , "plese enter a valid amount");
        userDeposites[msg.sender] = false;
    }

    function withdraw(uint amount) public {
        require(amount > 0, "please enter a valid amount");
        require(userDeposites[msg.sender] == false, "insufficient balance");
        (bool isSecuess , ) = payable(msg.sender).call{value: amount}("");
        require(isSecuess, "withdraw failed");
        userDeposites[msg.sender] = true;
    }

}
