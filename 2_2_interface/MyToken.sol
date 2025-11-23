// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface MyToken { // 定义接口
    function transfer(address payable _to, uint amount) external payable ;
}

contract SimpleToken is MyToken {
    mapping(address => uint) public balances;
    constructor() payable {
        balances[msg.sender] = 10000;
    }

    function transfer(address payable _to,uint amount) public payable override {
        require(balances[msg.sender] >= amount, "Insufficient balance"); 
        balances[msg.sender] -= amount;
        balances[_to] += amount;
    }
}

contract Reward {
    // immutable是用于状态变量的修饰符，它的核心特点是：变量在合约部署时赋值（只能赋值一次），之后永久不可修改。
    MyToken immutable token;
    // 构造函数中传入 SimpleToken 合约的地址
    constructor (MyToken _myToken) {
        token = _myToken;
    }
    // 调用 SimpleToken 合约的 transfer 函数来发送奖励
    function sendBonus(address payable _to) public payable {
        // 调用接口中 transfer，不用关心具体实现
        token.transfer(_to, 100);  // 向用户发送100个代币作为奖励
    }
}