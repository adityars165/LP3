// SPDX-License-Identifier: UNLICENSED

pragma solidity ^0.8.0;

contract Bank{
    uint256 balance = 0;
    address public accOwner;

    constructor(){
        accOwner = msg.sender;
    }

    function Deposit() public payable {
        require(accOwner == msg.sender,"You are not the Owner");
        require(msg.value > 0, "Enter amount greater than 0");
        balance+=msg.value;
    }

    function Withdraw() public payable {
        require(accOwner == msg.sender, "You are not the Owner");
        require(msg.value > 0, "Enter amount greate than 0");
        require(balance > msg.value, "You dont have enough balance");
        balance -= msg.value;
    }

    function ShowBalance() public view returns(uint256){
        require(accOwner == msg.sender, "You are not the Owner");
        return balance;
    }
}