// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MixedExample {
    event Received(address sender, uint amount); // 定义Received事件
    event FallbackCalled(address sender,uint amount); // 定义FallbackCalled事件
    // 当纯以太币转账时触发
    receive() external payable {
        emit Received(msg.sender, msg.value); // 触发 Received()事件
    } 
    // 当调用不存在的函数或附加了数据时触发
    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value); // 触发 FallbackCalled()事件
    }
}