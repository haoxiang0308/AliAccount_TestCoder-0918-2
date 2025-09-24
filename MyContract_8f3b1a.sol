// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyContract_8f3b1a {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdraw() public {
        require(msg.sender == owner, "Only the owner can withdraw");
        owner.transfer(address(this).balance);
    }

    function() external payable {
        // Fallback function to receive Ether
    }
}