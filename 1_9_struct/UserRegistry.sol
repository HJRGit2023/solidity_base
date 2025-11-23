// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UserRegistry {
    struct User {
        string name;
        uint age;
        bool isRegistered;
    }
    mapping(address => User) public users;
    address public owner;

    function registerUser(string memory _name, uint _age) public {
        require(!users[msg.sender].isRegistered, "User already registered");
        users[msg.sender] = User(_name, _age, true);
    }

    function getUser(address _userAddress) public view returns (string memory, uint, bool) {
        require(users[_userAddress].isRegistered, "User not registered");
        return (users[_userAddress].name, users[_userAddress].age, users[_userAddress].isRegistered);
    }
}