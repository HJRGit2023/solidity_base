// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ReceiveExample {
    event Received(address sender, uint256 amount) ;
    // 仅用于接收以太币
    receive() external payable {
        emit Received(msg.sender, msg.value);
    }
}