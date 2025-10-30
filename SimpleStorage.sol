// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    uint256 public storedNumber;
    string public storedText;
    address public owner;

    constructor(uint256 _initialNumber, string memory _initialText) {
        storedNumber = _initialNumber;
        storedText = _initialText;
        owner = msg.sender;
    }

    function setValues(uint256 _newNumber, string memory _newText) public {
        require(msg.sender == owner, "Only owner can set values");
        storedNumber = _newNumber;
        storedText = _newText;
    }
}