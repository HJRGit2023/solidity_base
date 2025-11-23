// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CustomErrorExample {
    error Unauthorized(address caller);  // 自定义错误
    address public owner;
    constructor() {
        owner = msg.sender;
    }

    function restrictedFunction() public view{
        if (msg.sender != owner) {
            revert Unauthorized(msg.sender);  // 使用自定义错误
        }
    }

    function transferOwner(address newOwner) public {
        // 中文前需要加unicode，solidity才能正确解析中文内容
        require(msg.sender == owner, unicode"只有当前合约的所有人才能调用合约");
        owner = newOwner;
    }
}