// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimplePayableContract_12345 {
    address payable public owner;
    uint256 public totalValue;

    constructor() {
        owner = payable(msg.sender);
    }

    function deposit() public payable {
        require(msg.value > 0, "Value must be greater than 0");
        totalValue += msg.value;
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        owner.transfer(address(this).balance);
        totalValue = 0;
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}