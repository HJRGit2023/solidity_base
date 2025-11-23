// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ScopeExample {
    uint public data = 9; // 公共 状态变量
    uint internal idata = 3; // 内部 状态变量
    function funcCallPublic() public view returns (uint){ // 读取状态变量用view，函数不修改状态（即不修改state）
        return data; // 函数内部访问  公共状态变量
    }
}

contract Caller {
    ScopeExample scopeEx = new ScopeExample();
    function funcCallExternalPublic() public view returns (uint){
        return scopeEx.data(); // 调用自动生成的getter函数，返回uint256
    }
}

contract ScopeExample2 is ScopeExample {
    uint storedData;
    function y() public returns (uint) {
        idata = 3; // 继承的合约可以访问父合约的 内部 状态变量
        return idata;
    }

    function getResult() public view returns (uint,uint){
        uint a = 1;               // 局部变量
        uint b = 2;
        uint result = a + b;
        return (result, storedData);        // 访问状态变量
    }
}