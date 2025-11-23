// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PointerSystem {
    mapping(address => uint) public points;
    address[] users;

    function addUser(address _user) public {
        require(points[_user] == 0, "User already exists.");
        users.push(_user);
        points[_user] = 100; // 初始化用户积分为100
    }

    function transferPoints(address _to, uint _amount) public {
        require(points[msg.sender] >= _amount, "Insufficient points.");
        points[msg.sender] -= _amount;
        points[_to] += _amount;
    }

    function getAllUsers() public view returns (address[] memory) {
        return users;
    }

    function deposit() public payable {
        points[msg.sender]+=msg.value;
    } 

    function getUser(address _adr) public view returns (address,uint) {
        return (_adr, points[_adr]);
    }
}