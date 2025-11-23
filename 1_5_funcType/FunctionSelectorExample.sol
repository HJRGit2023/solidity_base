// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FunctionSelectorExample {
    // 选择器 状态变量
    bytes4 public storedSelector;
    // 计算x的平方
    function square(uint x) public pure returns (uint) {
        return x*x;
    }
    // 获取double(uint)的选择器
    function getDoubleSelector() public pure returns (bytes4) {
        // return bytes4(keccak256("double(uint256)")); // 两种都可以
        return this.double.selector; // 获取函数的选择器
    }
    // 获取square(uint)的选择器
    function getSquareSelector() public pure returns (bytes4) {
        // return bytes4(keccak256("square(uint256)"));
        return this.square.selector; // 获取函数选择器
    }
    // 计算x的两倍
    function double(uint x) public pure returns (uint) {
        return 2*x;
    }
    // 函数：根据传入的选择器动态调用 square 或 double 函数, public 后跟pure会报错
    function executeFunction(bytes4 selector, uint x) public returns (uint) {
        (bool success, bytes memory data) = address(this).call(abi.encodeWithSelector(selector, x));
        require(success, "Function call failed");
        return abi.decode(data, (uint));
    }
    // 函数：存储选择器到状态变量 storedSelector 中
    function storeSelector(bytes4 selector) public {
        storedSelector = selector;
    }
    // 函数：调用存储在 storedSelector 中的函数，并返回结果
    function executeStoredFunction(uint x) public returns (uint) {
        // 首先检查 storedSelector 是否已设置，如果未设置则抛出错误。
        require(storedSelector != bytes4(0), "Selector not set");
        (bool success, bytes memory data) = address(this).call(abi.encodeWithSelector(storedSelector, x));
        // 使用存储的选择器调用函数，并返回结果
        require(success, "Function call failed");
        return abi.decode(data, (uint));
    }

}