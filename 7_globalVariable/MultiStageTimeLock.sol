// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MultiStageTimeLock {
    uint public unlockStage1Time; // 一阶段时间
    uint public unlockStage2Time; // 二阶段时间
    address public owner;

    constructor(uint _unlockStage1Time,uint _unlockStage2Time) {
        unlockStage1Time = block.timestamp + _unlockStage1Time*1 days;// 延后_unlockStage1Time天
        unlockStage2Time = block.timestamp + _unlockStage2Time*1 days;// 延后_unlockStage2Time天
        owner = msg.sender;
    }

    function withdrawStage1() public view {
        require(block.timestamp > unlockStage1Time, "Stage 1 funds are locked.");
        require(msg.sender == owner, "Only owner can withdraw.");// 提取第一阶段资金操作
    }

    function withdrawStage2() public view {
        require(block.timestamp > unlockStage2Time, "Stage 2 funds are locked."); 
        require(msg.sender == owner, "Only owner can withdraw.");// 提取第二阶段资金操作
    }
}