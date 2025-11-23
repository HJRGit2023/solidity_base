// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ExternalContract {
    function getValue() public pure returns (uint) {
        return 42;
    }

    function willRevert() public pure {
        revert("This function always fails"); // 自定义错误
    }
}

contract TryCatchExample {
    ExternalContract externalContract;
    constructor() {
        externalContract = new ExternalContract();
    }
    function tryCatchTest() public view returns (uint, string memory) {
        try externalContract.getValue() returns (uint value) {
            return (value, "success");
        } catch {
            return (0, "failed");
        }
    }

    function tryCatchWithRevert() public view returns (string memory) {
       try externalContract.willRevert() {
            return "This will not execute";
       } catch Error(string memory reason) {
            return reason;
       } catch {
            return "Unknow error";
       }
    }
}