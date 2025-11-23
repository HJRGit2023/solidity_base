// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Hello {
    // 因selfdestruct过时增加的状态变量---------starting
    bool public isTerminated; // 标记合约是否已终止的状态（true表示终止，合约功能会被禁用） 
    address payable public owner; // 存储合约拥有者的地址（仅拥有者能执行终止操作）。
    // 终止合约（禁用功能）：作用是禁用合约 + 转移剩余 ETH
    function terminate() public onlyOwner {
        isTerminated = true;
        // 转移剩余ETH 将合约地址中剩余的所有 ETH，转移到owner（合约拥有者）的地址中。
        owner.transfer(address(this).balance);
    }
    // 权限控制的修饰符，作用是限制仅合约拥有者能调用terminate函数
    modifier onlyOwner() {
        // 校验调用者是否是owner，若不是则回滚交易并提示 “Not owner”。
        require(msg.sender == owner, "Not owner");
        _;
    }
    // 因selfdestruct过时增加的状态变量---------end
    // 合约中的成员函数
    function sayHi() public pure returns (string memory){
        return "Hi";
    }
    // 获取合约地址，
    function getAddress() public view returns (address) {
        // 可以显示的把this转换为address地址
        return address(this); // 返回当前合约的地址
    }
    // 销毁合约 使用 selfdestruct 函数销毁合约，同时将合约中的以太币发送到指定地址。
    function destroyContract(address payable recipient) public {
        // selfdestruct(recipient); // 使用selfdestruct销毁合约 并发送以太币
    }
    // 可支付回退函数
    receive() external payable {

    }
}

contract HelloType {
    function getContractInfo() public pure returns (string memory, bytes memory, bytes memory) {
        // 使用type关键字获取合约的信息
        // type(Hello).name: 获取合约的名字。
        // type(Hello).creationCode: 获取创建合约的字节码。
        // type(Hello).runtimeCode: 获取合约运行时的字节码。
        return (type(Hello).name, type(Hello).creationCode, type(Hello).runtimeCode);
    } 
}

contract AddressChecker {
    // 通过地址判断是否合约
    function isContract(address addr) internal view returns (bool) {
        uint256 size;
        // 通过 EVM的 extcodesize 操作码判断一个地址是否为合约地址
        assembly { size := extcodesize(addr)}  // 获取地址的代码大小
        return size > 0;  // 大于 0 说明是合约地址
    }
     // 通过地址判断是否合约
     function isContract2(address addr) public view returns (bool) {
        return isContract(addr);
    }
    // 在合约外部，可以使用 Web3.js 的 getCode 方法判断地址类型。示例代码（JavaScript）
    // web3.eth.getCode("0x1234567890123456789012345678901234567890").then(console.log);
    // 输出 "0x" 表示外部账号地址，其他字节码表示合约地址
}

