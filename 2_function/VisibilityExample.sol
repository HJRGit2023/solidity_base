// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
/* 函数可见性修饰符 */
contract VisibilityExample {
    // 只能在 定义该函数   的合约   内部调用
    function privateFunction() private pure returns (string memory){
        // internalFunction(); // 可在内部调用
        // this.externalFunction(); // 可在内部调用,只能用this调用
        // publicFunction(); // 可在内部调用
        return "Private function called";
    }
    // 可在  定义该函数  的合约  内部调用，也可从  继承该合约  的子合约   中调用
    function internalFunction() internal pure returns (string memory) {
        // privateFunction(); // private 可见性（仅当前合约内部可调用）
        // 存在无效调用（如 this.externalFunction()），
        // 导致编译器判定后续代码（如 return "Internal function called"）无法被执行。
        // this.externalFunction(); // external函数在内部调用需确保逻辑合法
        // publicFunction(); // 直接调用 （若需调用，直接写函数名即可，无需this）
        return "Internal function called";
    }
    // 只能从合约外部调用。如果需要从合约内部调用，必须使用this关键字。
    function externalFunction() external pure returns (string memory) {
        // privateFunction(); // 可在内部调用
        // internalFunction(); // 可在定义该函数的合约内部调用，也可在子合约调用
        // publicFunction(); // 任何地方可调用
        return "External function called";
    }
    // 可以从  任何地方  调用，包括  合约内部、继承合约  和   合约外部
    function publicFunction() public view returns (string memory) {
        privateFunction();
        internalFunction();
        this.externalFunction();
        return "Public function called";
    }
}