// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0; // 大于 0.8.0 版本的编译器

contract Value {
    uint256 public tokenBalance; // 状态变量
    constructor() {
        tokenBalance = 0;
    }

    function addValue() payable public {
        tokenBalance = tokenBalance + (msg.value/10);
    }

    function getTokenBalance() view public returns (uint256) {
        return tokenBalance;
    }
}