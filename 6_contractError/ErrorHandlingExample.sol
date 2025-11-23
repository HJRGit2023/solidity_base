// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ErrorHandlingExample {
    uint public balance = 10000;
    function sendhalf(address payable addr) public payable {
        require(msg.value % 2 == 0, "Even value required."); // 判断输入的值是否是偶数
        uint balanceBeforeTransfer = address(this).balance;
        addr.transfer(msg.value / 2);

        // 显式转换为address payable  或者 入参 addr定义为address payable类型
        // address payable payableAddr = payable(addr);
        // payableAddr.transfer(msg.value / 2);

        assert(address(this).balance == balanceBeforeTransfer - msg.value / 2); // 内部错误检查
    }

    function updateBalance(uint newBalance) public returns (uint,uint) {
        balance = newBalance;
        return (address(this).balance, balance);
    }

    fallback() external payable {
        // address(this).balance表示合约的当前ETH，是只读的，不可修改，下一句需要注释
        // address(this).balance += msg.value; 
    }
}