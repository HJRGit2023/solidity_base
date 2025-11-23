// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ReceiveETH {
    // 收到eth事件，记录amount和gas
    event Log(uint amount, uint gas);
    
    // receive方法，接收eth时被触发
    receive() external payable{
        emit Log(msg.value, gasleft()); // 返回当前合约执行剩余的 Gas 数量
    }
    
    // 返回合约ETH余额
    function getBalance() view public returns(uint) {
        return address(this).balance;
    }
}

contract SendEth {
    // 构造函数，payable使得部署的时候可以转eth进去
    constructor() payable {} 
    // receive方法，接收eth时被触发
    receive() external payable {}
    // transferETH 转移给_to地址amount数量的ETH
    function transferETH(address payable _to, uint amount) external payable {
        _to.transfer(amount);
    }
    error SendFailed(); // 用send发送ETH失败error
    // send()发送ETH
    function sendETH(address payable _to, uint amount) external payable {
        // 处理下send的返回值，如果失败，revert交易并发送error
        bool sendB = _to.send(amount); // send发送ETH，返回bool值，需要根据bool值特殊处理
        if (!sendB) {
            revert SendFailed(); 
        }
    }
    error CallFailed(); // 用call发送ETH失败error
    // call 方式发送ETH
    function callETH(address payable _to, uint amount) external payable {
        // 处理下call的返回值，如果失败，revert交易并发送error
        (bool success,) = _to.call{value: amount}("");
        if (!success) {
            revert CallFailed();
        }
    }
}