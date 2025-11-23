// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Person {
    string name = "lisi"; // 没有设置访问修饰符，默认是internal类型，internal类型子合约可以访问
    uint age = 22;
}

contract Employee {
    uint id;
    string job = "wenyuan";

    function work() public virtual returns (string memory,string memory, uint) {
        return ("Employee working",job, id);
    }
}

contract Manager is Person, Employee {
    function work() public view  override returns (string memory,string memory,uint) {
        return ("Employee Manager working",job,id); // 子合约可直接访问父合约的internal变量
    }
}