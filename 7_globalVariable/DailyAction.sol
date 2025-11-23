// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/* 一天只执行一次 */
contract DailyAction {
    uint public lastActionTime;
    address public owner;
    constructor() {
        owner = msg.sender;
        lastActionTime = block.timestamp - 1 days; // 初始化为可立即执行
    }

    function performAction() public {
        require(msg.sender == owner, "Only owner can perform this action.");
        require(block.timestamp >= lastActionTime + 1 days, "You can only perform this action once per day.");
        lastActionTime = block.timestamp;// 更新最后一次执行时间
        // 执行具体操作
    }
}