// SPDX-License-Identifier: MIT
pragma solidity >=0.7.6 <0.9.0; // 大于等于0.7.6 小于0.9.0

contract SolidityTest {
    uint storageData; // 状态变量
    // 构造函数的public可见性是多余的，因为构造函数本身的特性就是在部署时执行，其可见性设置会被忽略。
    // 可将构造函数的public修饰符移除，因为它在该版本的 Solidity 中是无效的，这样可以消除警告信息，使代码更规范。
    // constructor() public {
    constructor() {
        storageData = 100; // 修改状态变量
    }
    function getResult() public pure returns ( uint ) {
        uint a = 10; // 定义局部变量
        uint b = 20;
        uint result = a + b;
        return result ; // 访问局部变量
    }
}