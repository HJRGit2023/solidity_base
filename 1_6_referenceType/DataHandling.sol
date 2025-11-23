// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DataHandling {
    uint[] public data; // storage 存储的动态数组
    // 将 memory newData赋值给 storage 的data，创建独立拷贝
    function updateData(uint[] memory newData) public payable  {
        data = newData; // 持久化存储data 开销大
    }
    // 返回 storage data数组
    function getData() public view returns (uint[] memory){
        return data; // 返回storage中的数据作为memory中的数组
    }
    // 修改storage中的data数组中指定索引位置的值
    function modifyStorageData(uint index, uint value) public {
        require(index < data.length, "Index out of bounds");
        data[index] = value; // 修改storage中的值，开销较大 storage持久化，所以开销大
    }

    function modifyMemoryData(uint[] memory memData) public pure returns ( uint[] memory ) {
        if (memData.length > 0) {
            memData[0] = 999; // 修改memory中的值，不涉及持久化存储，开销较小
        }
        return memData; // 返回 memory 数组
    }

}