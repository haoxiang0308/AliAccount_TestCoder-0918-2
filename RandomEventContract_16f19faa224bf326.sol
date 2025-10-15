// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录转账信息
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 定义一个事件，用于记录账户余额更新
    event BalanceUpdated(
        address indexed account,
        uint256 oldBalance,
        uint256 newBalance
    );
    
    // 合约余额映射
    mapping(address => uint256) public balances;
    
    // 构造函数，为部署者设置初始余额
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // 触发事件的函数：转账
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        uint256 oldSenderBalance = balances[msg.sender];
        uint256 oldReceiverBalance = balances[_to];
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发转账事件
        emit Transfer(msg.sender, _to, _value);
        
        // 触发余额更新事件（发送方）
        emit BalanceUpdated(msg.sender, oldSenderBalance, balances[msg.sender]);
        
        // 触发余额更新事件（接收方）
        emit BalanceUpdated(_to, oldReceiverBalance, balances[_to]);
    }
    
    // 触发事件的函数：存款
    function deposit(uint256 _amount) public {
        uint256 oldBalance = balances[msg.sender];
        balances[msg.sender] += _amount;
        
        // 触发余额更新事件
        emit BalanceUpdated(msg.sender, oldBalance, balances[msg.sender]);
    }
}