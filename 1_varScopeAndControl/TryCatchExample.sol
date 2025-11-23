// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TryCatchExample {
    function tryCatchDemo(address _contractAddress) public view{
        // 尝试调用外部合约的函数
        try ExternalContract(_contractAddress).someFunction() returns (bool result) {
            // 如果调用成功，处理结果
            require(result, "Function call failed");
        } catch (bytes memory reason) {
            // 捕获错误并处理
            if (keccak256(abi.encodeWithSignature("Error(string)", "Invalid sender")) == keccak256(reason)) {
                revert("Caught error: Invalid sender");
            } else {
                revert("Unknown error occurred");
            }
        }
    }
}

contract ExternalContract {
    function someFunction() public view returns (bool) {
        // 可能抛出异常的函数
        if (msg.sender == address(0)) {
            revert("Invalid sender");
        }
        return true;
    }
}