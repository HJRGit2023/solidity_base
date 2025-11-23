// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IVault { // 接口不需要contract关键字
    function deposit(uint amount) external payable ;// 不用加virtual关键字，隐式地标记为 virtual
    function transfer(address payable _to, uint amount) external payable ;
}

contract Bank is IVault {
    mapping(address => uint256) public balances;
    function deposit(uint amount) external payable override {
        balances[msg.sender]+=amount;
    }

    function transfer(address payable _to, uint amount) external payable override {
        require(balances[msg.sender] >= amount,"Insufficient balance");
        balances[msg.sender]-=amount;
        balances[_to]+=amount;
    }
 }