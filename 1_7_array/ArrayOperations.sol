// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ArrayOperations {
    uint256[] public dynamicArray;// 动态数组 状态变量
    uint[][5] multiArray;  // 一个元素 为变长数组  的  静态数组
    

    constructor() {
        multiArray[0].push(1); // 向第一个动态数组添加元素1]
        multiArray[0].push(2); // 向第一个动态数组添加元素2
        multiArray[1].push(3); // 向第二个动态数组添加元素3
        multiArray[1].push(4); // 向第二个动态数组添加元素4
        // 初始化第三个动态数组（索引2），添加至少2个元素
        multiArray[2].push(0);
        multiArray[2].push(1);
    }
    function pushElement(uint256 _element) public {
        dynamicArray.push(_element); // 向数组添加元素
    }

    function popElement() public {
        dynamicArray.pop(); // 删除数组最后一个元素
    }

    function getLength() public view returns (uint) {
        return dynamicArray.length;  // 获取数组长度
    }

    function getArrayEleByIndex() public view returns (uint256) {
        uint element = multiArray[2][1];  // 访问  第三个动态数组   的 第二个元素
        return element;
    }
    // 数组切片
    function sliceArray(bytes calldata _payload) external pure returns (bytes4, address){
        bytes4 sig = abi.decode(_payload[:4], (bytes4));  // 解码函数选择器
        address owner = abi.decode(_payload[4:], (address));  // 解码地址
        return (sig, owner);
    }

    function getSelector(string memory _func) public pure returns (bytes4) {
        return bytes4(keccak256(bytes(_func)));
    }
}