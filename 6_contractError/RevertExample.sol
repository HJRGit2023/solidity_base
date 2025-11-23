// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RevertExample {
    function checkValue(uint _value) public pure {
        if (_value > 10) {
            revert("Value cannot exceed 10"); // 返回自定义错误信息
        }
    }
}