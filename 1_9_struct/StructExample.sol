// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StructExample {
    struct User {
        string name;
        uint age;
        mapping(string => uint) score;
    }
    mapping(address => User) public users;
    function createUser(string memory _name, uint _age) public {
        User storage user = users[msg.sender];
        user.name = _name;
        user.age = _age;
    }
    function updateUserScore(string memory _subject, uint _score) public {
        User storage user = users[msg.sender];
        user.score[_subject] = _score;
    } 

    function getUserScore(string memory _subject) public view returns (uint) {
        User storage user = users[msg.sender];
        return user.score[_subject];
    }
}