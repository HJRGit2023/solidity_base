// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract OverloadingExample {
    /* 函数重载，以下两个函数名都为f，参数列表不一样，即是重载 */
    function f(uint _in) public pure returns (uint) {
        return _in;
    }

    function f(uint _in, bool _flag) public pure returns (uint) {
        return _flag ? _in : 0;
    }
}