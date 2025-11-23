// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleWallet {
    // 映射 一个address的key，一个uint256的value
    mapping (address => uint256) public balances;

    function deposit() public payable {

    }
}