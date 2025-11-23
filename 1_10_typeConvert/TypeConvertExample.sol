// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TypeConvertExample {
    int8 y = -3; 
    function intConv() public view returns (uint) {
        // 安全校验：确保有符号数非负，再转换
        require(y >= 0, "Negative value cannot convert to uint");
        uint8 x = uint8(y); 
        return x;
    }
    // 如果转换成更小的类型，变量的值会丢失高位。 
    uint32 a = 0x12345678; 
    function intConvSmall() public view returns (uint16) {
        uint16 b = uint16(a); // b = 0x5678 
        return b;
    }
    // 转换成更大的类型，将向左侧添加填充位 
    uint16 a1 = 0x1234;
    function intConvBig() public view returns (uint32) {
        uint32 b1 = uint32(a1); // b = 0x00001234 
        return b1;
    }
    // 转换到更小的字节类型，会丢失后面数据。 
    bytes2 a2 = 0x1234; 
    function byteConvSmall() public view returns (bytes1) {
        bytes1 b2 = bytes1(a2); // b = 0x12 
        return b2;
    }
    //转换为更大的字节类型时，向右添加填充位。 
    bytes2 a3 = 0x1234;  
    function byteConvBig() public view returns (bytes4) {
        bytes4 b3 = bytes4(a3); // b = 0x12340000 
        return b3;
    }
    // 把整数赋值给整型时，不能超出范围，发生截断，否则会报错。
    function numConvUint() public pure returns (uint8,uint32,uint16) {
        uint8 a4 = 12; // 正确 
        uint32 b4 = 1234; // 正确 
        // uint16 c4 = 0x123456; // 错误,
        uint16 c4 = 0xffff; // 0xffff 表示10进制65535
        return (a4,b4,c4);
    }


}