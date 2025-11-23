// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract controlTest {
    function testWhile() public pure returns (uint) {
        uint i = 0;
        uint sumOdd = 0;
        while(true) {
            i++;
            if (i % 2 == 0) {
                continue; // 跳过偶数
            }
            if (i > 10) {
                break; // 终止循环
            }
            sumOdd += i;
        }
        return sumOdd; // 返回奇数之和
    }

    function testFor() public pure returns (uint256, uint256) {
        uint sumEven = 0;
        uint sumOdd = 0;
        for (uint i = 0; i < 10; i++) { // 不能忽略()
            if (i % 2 == 0) {
                sumEven += i; // 累加偶数
            } else {
                sumOdd += i; // 累加奇数
            }
        }
        return (sumEven, sumOdd); // 返回奇数和与偶数和
    }
}