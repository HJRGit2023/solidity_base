// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AssertRequireExample {
    address public owner;
    // 部署时执行 constructor
    constructor() {
        owner = msg.sender;
    }

    function transferOwnership(address newOwner) public {
        require(msg.sender == owner, "Only the owner can transfer ownership.");// 检查调用者是否为合约所有者
        owner = newOwner;
    }

    function checkBalance(uint8 a, uint8 b) public pure returns (uint8) {
        uint8 result = a + b;
        assert(result >= a); // 检查溢出
        return result;
    }
}