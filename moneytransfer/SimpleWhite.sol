// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleWhite {
    // 定义一个 address 类型的变量
    address public myAddress;
    address public myAddress1;
    address public myAddress2;
    uint256 balance;  
    // 初始化 address 变量,需要在构造函数中 或者 声明时  或者  函数中赋值
    constructor () {
        myAddress = 0x1234567890123456789012345678901234567890;
        myAddress1 = 0x1234567890123456789012345678901234567890;
        myAddress2 = msg.sender;  // 当前合约调用者的地址 // msg.sender在构造函数中代表部署者地址
        balance = myAddress1.balance; // 获取地址余额（单位：wei）
    }

    mapping(address => bool) public whitelist;

    function addToWhitelist(address _user) public {
        whitelist[_user] = true;
    }

    function isWhitelisted(address _address) public view returns (bool) {
        return whitelist[_address];
    }
    // 授权支付合约
    function pay(address payable recipient) public payable {
        require(whitelist[recipient], "Recipient is not whitelisted.");
        recipient.transfer(msg.value);
    }
    
}