// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/* 实现一个简单的存款和取款合约 */
contract SimpleWallet {
    
    mapping(address => uint256) public balances;
    // 存款函数 // 确保余额正确更新 
    function deposit() external payable {
        // msg.sender 当前合约调用者的地址,如果在构造函数中，则是部署者的地址
        balances[msg.sender] += msg.value; 
    }
    // 检查余额减少和以太币成功转移
    function withdraw(uint256 amount) public {
        // Insufficient balance 余额不足：指账户中的资金不足以支付特定的费用或交易
        require(balances[msg.sender] >= amount, "Insufficient balance"); 
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    } 

    function checkBalance() public view returns (uint256) {
        return balances[msg.sender]; // 查询余额
    }

    // 回退函数fallback，需要receive函数，无Calldata触发receive函数，有Calldata触发fallback，
    receive() external payable {
        // 引用存款逻辑  内部函数
        balances[msg.sender] += msg.value;
    }
    // 这里fallback和receive引用相同的逻辑_deposit()
    // fallback(bytes calldata input) external payable returns (bytes memory output) {
    fallback() external payable {
        // 引用存款逻辑 内部函数
        balances[msg.sender] += msg.value;
    }

}