// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TestOverflow {
    function add1() public pure returns (uint8) { 
        uint8 x = 128; 
        uint8 y = x * 2; 
        return y; 
    } 
    function add2() public pure returns (uint8) {
        uint8 i = 240;
        uint8 j = 16;
        uint8 k = i + j; 
        return k;
    }
    function sub1() public pure returns (uint8) {
        uint8 m = 1;
        unchecked { // 显式关闭溢出检查，使用 unchecked 块
            uint8 n = m - 2;
            return n; // 将 return 移入 unchecked 块内
        }
    }
}
