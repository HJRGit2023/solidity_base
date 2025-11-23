// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TimeLock {
    uint public unlockTime;
    address public owner;
    constructor(uint _lockTime) {
        owner = msg.sender;
        unlockTime = block.timestamp + _lockTime*1 days; // 锁定指定天数
    }

    function withdraw() public view{
        require(block.timestamp > unlockTime, "Funds are locked.");
        require(msg.sender == owner, "Only owner can withdraw."); // 执行提款操作
    }
}