// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BeggingContract {
    address payable public owner; 
    constructor() {
        owner = payable(msg.sender);
    }
    mapping(address => uint) private balances;
    mapping(address => mapping(address => uint)) private users;
    // 用户向合约捐赠 代币
    function donate(address sender, uint amount) public payable {
        require(balances[sender] >= amount, "Insufficient balance");
        balances[sender] -= amount;
        balances[owner] += amount;
        users[owner][sender] += amount; // 记录捐赠用户的捐赠记录
        owner.transfer(amount); // 向合约中存入amount代币
    }
    // 允许合约所有者提取所有资金
    function withdraw() public onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "Owner's Wallet: no ETH to withdraw");
        
        // (bool success, ) = owner.call{value: balance}("");
        owner.transfer(balance);
        // require(success, "Owner's Wallet: ETH transfer failed");
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Owner Wallet: caller is not the owner");
        _;
    }

    function getDonation(address sender, address recipient) public view returns (address, uint){
        return (sender, users[recipient][sender]);
    }

    function createrUser(address payable user,uint amount) public {
        balances[user] = amount;
        user.transfer(amount);
    }

    receive() external payable {}
}