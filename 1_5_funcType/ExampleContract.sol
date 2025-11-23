// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ExampleContract {
    uint256 public stateVar; // 状态变量 存储在(storage => stateDB)
    mapping(address => uint256) public balances;
    uint256[] someStorageArray;
    // 常量（编译时确定，在字节码中）
    uint256 public constant CONSTANT_VAR = 1000; 
    // immutable （部署时确定，在代码区）
    uint256 public immutable IMMUTABLE_VAR;
    constructor() {
        IMMUTABLE_VAR = 500;
    }

    function testMemory() public pure returns (string memory) {
        return "Test Memory";
    }

    function claimVar() public view returns (uint256){
        // ===存储在 memory
        uint256[] memory memoryArray = new uint256[](3);
        string memory str = "Hello";
        bytes memory tempBytes = new bytes(10);
        // ===

        // === 存储在 stack
        uint256 stackVar = 123;
        bool flag = false;
        address addr = msg.sender; // 或者 address addr = address("0x0"); 
        uint8 smallNum = 255;
        // ===

        // === storage 指针 指向 stateDB
        uint256[] storage storageArray = someStorageArray;
        mapping(address => uint256) storage storageMap = balances;

        TempStruct memory tempStruct = TempStruct(1, "Hello");
        TempStruct memory tempStruct2 = TempStruct({
            value : 100,
            name : "Test"
        });

        // 循环中的变量(栈上)
        for (uint256 i = 0; i < 3; i++) {
            uint256 loopVar = i*2;
            memoryArray[i] = loopVar;
        }
        return stateVar;
    }
    // 纯计算pure 纯函数中的变量（全部在栈上）
    function pureFunction(uint256 x) public pure returns (uint256) {
        uint256 y = x*2;
        return y;
    }
    // sload 操作：view 读取状态变量stateVar，
    function viewFunction() public view returns (uint256) {
        return stateVar;
    }

    // 引用传递
    function referenceExample(uint256[] memory inputMemoryArray) public {
        // memory 到 memory 引用
        uint256[] memory localArray = inputMemoryArray;

        // storage 使用sload => someStorageArray，storage 操作 修改了 stateDB的 someStorageArray
        someStorageArray.push(100);
        // return someStorageArray; // memory 转为 storage
    } 

    struct TempStruct {
        uint256 value;
        string name;
    }

    function memoryTempStruct(string calldata name,uint256 val) public view returns(TempStruct memory){
        // TempStruct memory tempStruct = TempStruct(val,name);
        // name = string.concat(name, "abdc"); // calldata name 不可修改，会报错
        TempStruct memory ts = TempStruct({
            name: name,
            value: val
        });
        return ts;
    }

    function _call(TempStruct calldata ts) public pure returns (TempStruct memory) {
        return ts;
    }

    function _call2(TempStruct calldata ts) internal  pure returns (TempStruct memory) {
        TempStruct memory ts2 = ts;
        return  ts2;
    }

    // memory 可以通过calldata得到
    // calldata 不能在函数中声明
    function calldataTempStruct(TempStruct calldata ts) public pure returns (TempStruct memory) {
        // ts.name = "qaq";
        // TempStruct memory ts2 = ts;
        // return ts2;
        // TempStruct calldata ttt = TempStruct(12, "zood");
        return _call2(ts); // internal _call2()也可以调用
        // return _call(ts); // public _call()可以调用
        // return ts;
    }

    

}