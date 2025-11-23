// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Car {
    uint public speed;
    function drive() public virtual returns (string memory){
        return "Father Car dirve";
    }
}

contract ElectricCar is Car {
    uint public batteryLevel;

    function drive() public pure override returns (string memory){
        return "child ElectricCar drive";
    }
}