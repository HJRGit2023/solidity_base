// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract TestInt {
    int8 a = -1;
    int16 b = 2;
    uint32 c = 10; 
    uint8 d = 16; 
    // function 函数名(< 参数类型 > < 参数名 >) < 可见性 > < 状态可变性 > [returns(< 返回类型 >)] {
    function add(uint x, uint y) public pure returns (uint z) {
        z = x + y;
    }
    function sub(int x, int y) public pure returns (int xy) {
        // 当 x < y 时，require 条件不满足，会显式触发 revert 并返回自定义错误信息，让错误逻辑更清晰。
        require(x >= y, "x must be greater than or equal to y to avoid underflow");
        // z = x - y;
        xy = x - y;
    }
    function mul(uint x, uint y) public pure returns (uint z) {
        z = x*y;
    }
    function divide(uint x, uint y) public pure returns (uint z) {
        z = x/y;
    }
    // 0000 0011 = 3 左移2位
    // 0000 1100 = 2^3+2^2 =12
    function leftShift(int x, uint y) public pure returns (int z) {
        z = x << y;
    }
    // 0000 0011 = 3
    // 0000 0000 = 0 往右移，左侧补0
    function rightShift(int x, uint y) public pure returns (int z) {
        z = x >> y;
    }
    function testPlusPlust() public pure returns (uint) {
        uint x = 1;
        uint y = ++x; // =x+1
        return y;
    }
}


