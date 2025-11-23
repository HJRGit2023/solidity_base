// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ArrayWork {
    address[] public addArray;
    // 向地址数组中增加一个 地址_add
    function addAddress(address _add) public{
        addArray.push(_add);
    }
    // 移除地址数组  最后一个元素
    function popAddress() public {
        addArray.pop();
    }
     // 移除地址数组  第index个元素
    function removeAddress(uint index) public {
        delete addArray[index];
    }
    // 通过索引 获取地址数组 对应下标的的地址
    function getAddress(uint index) public view returns(address){
        return addArray[index];
    }
    // 接收  数组作为参数  并返回  其元素之和
    function sumArr(uint[] memory _arr) public pure returns(uint sum){
        for (uint i=0;i<_arr.length;i++) {
            sum += _arr[i];
        }
        return sum;
    }
    // 删除数组中的 特定元素  并  调整数组长度
    function removeElement(uint[] memory arr, uint index) public pure returns (uint[] memory){
        require(index < arr.length, "Index out of bounds");
        // delete arr[index];// delete只是把arr对应index的值改为0，并不会改变arr长度
        // 1. 计算新数组长度（原长度-1）
        uint newLength = arr.length - 1;
        // 2. 创建指定长度的memory数组
        uint[] memory newArr = new uint[](newLength);
        // 3. 复制索引前的元素
        for (uint i=0;i<index;i++) {
            newArr[i] = arr[i]; // 
        }
        // 复制索引后的元素（跳过被删除的位置）
        for (uint i=index +1;i<arr.length;i++) {
            newArr[i-1] = arr[i];
        }
        return newArr;
    }
}