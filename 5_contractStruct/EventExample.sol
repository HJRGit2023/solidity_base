// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    event DataChanged(uint newValue); // 定义事件
    uint public data;
    function setData(uint _newValue) public {
        data = _newValue;
        emit DataChanged(_newValue); // 触发事件
    }
}