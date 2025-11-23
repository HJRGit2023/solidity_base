// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ContractSimple {
    //function 函数名(参数类型 参数变量, ...) 可见性 状态可变性修改，returns返回类型(元组方式接收返回参数)   
    // 使用返回变量名,returns使用o_sum, o_product这两个变量名   
    function arithmetic(uint _a, uint _b) public pure returns (uint o_sum, uint o_product) {
        o_sum = _a + _b;
        o_product = _a * _b;
    }
     // 返回元组 直接在return语句中提供返回值
    function arithmetic2(uint _a, uint _b) public pure returns (uint, uint) {
        return (_a + _b, _a * _b);
    }
    // 直接在return语句中提供返回值
    function f() public pure returns (uint, bool, uint) {
        return (7, true, 2);
    }
    function g() public pure returns (uint,bool, uint){
        (uint x, bool b, uint y) = f();  // 多值赋值
        return (x, b, y);
    }

}