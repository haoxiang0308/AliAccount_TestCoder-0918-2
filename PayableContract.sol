// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableExample {
    // Events
    event PaymentReceived(address from, uint256 amount);
    event Withdrawal(address to, uint256 amount);
    
    // State variables
    address public owner;
    uint256 public contractBalance;
    
    // Modifier
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    // Constructor
    constructor() {
        owner = msg.sender;
    }
    
    // Payable function that can receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Must send some Ether");
        contractBalance += msg.value;
        emit PaymentReceived(msg.sender, msg.value);
    }
    
    // Function to withdraw all Ether from the contract
    function withdraw() public onlyOwner {
        uint256 amount = contractBalance;
        contractBalance = 0;
        payable(owner).transfer(amount);
        emit Withdrawal(owner, amount);
    }
    
    // Function to get the contract's balance
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}