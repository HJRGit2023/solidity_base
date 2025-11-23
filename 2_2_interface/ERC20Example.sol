// SPDX-License-Identifier: MIT
pragma solidity >=0.5.0 <0.9.0;

interface IERC20 {
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
}

contract ERC20Example is IERC20 {
    string public name;
    string public symbol;
    uint8 public decimals;

    uint256 private _totalSupply;
    mapping(address => uint256) private _balances;
    mapping(address => mapping(address => uint256)) private _allowances;

    constructor(uint256 initialSupply,
        string memory tokenName,
        string memory tokenSymbol,
        uint8 tokenDecimals) {
            name = tokenName;
        symbol = tokenSymbol;
        decimals = tokenDecimals;
        // a ** b 的意思是：计算 a 的 b 次方，即 a × a × a × ... × a（一共 b 个 a 相乘）。
        _totalSupply = initialSupply * (10 ** uint256(decimals));
        _balances[msg.sender] = _totalSupply;

        emit Transfer(address(0), msg.sender, _totalSupply);
    }

    function totalSupply() external view override returns (uint256) {
        return _totalSupply;
    }

    function balanceOf(address account) external view override returns (uint256) {
        return _balances[account];
    }
    function transfer(address recipient, uint256 amount) external override returns (bool) {
        _transfer(msg.sender, recipient, amount); // 内部函数
        return true;
    }
    function _transfer(address send,address recipient, uint256 amount) internal{
        require(send != address(0), "ERC20: transfer from the zero address");
        require(recipient != address(0), "ERC20: transfer recipient the zero address");
        require(_balances[send] >= amount, "ERC20: transfer amount exceeds balance");
        _balances[send]-=amount;
        _balances[recipient]+=amount;
        emit Transfer(send, recipient, amount);
    }
    function allowance(address owner, address spender) public view override returns (uint256){
        return _allowances[owner][spender];
    }
    function approve(address spender, uint256 amount) external override returns (bool){
        _approve(msg.sender, spender, amount);
        return true;
    }
    function _approve(address owner, address spender, uint256 value) internal {
        require(owner != address(0), "ERC20: approve from the zero address");
        require(spender != address(0), "ERC20: approve to the zero address");
        _allowances[owner][spender] = value;
        emit Approval(owner, spender, value);
    }
    function transferFrom(address sender, address recipient, uint256 amount) external override returns (bool){
        address spender = msg.sender;
        _spendAllowance(sender, spender, amount);
        _transfer(sender, recipient, amount);
        return true;
    }
    function _spendAllowance(address owner, address spender, uint256 amount) internal {
        uint currentAllowance = allowance(owner, spender);
        if (currentAllowance != type(uint256).max) {
            require(currentAllowance >= amount, "ERC20: insufficient allowance");
            unchecked {
                _approve(owner, spender, currentAllowance-amount);
            }
        }
    }

}

contract ERC20Wallet {
    ERC20Example immutable erc20Token;
    address public owner;
    // 事件：当钱包接收代币时触发
    event TokensReceived(address indexed token, address indexed from, uint256 value);
    // 事件：当钱包转移代币时触发
    event TokensTransferred(address indexed token, address indexed to, uint256 value);
    /**
     * @dev 构造函数，设置钱包所有者
     */
    constructor(ERC20Example _erc20Token) {
        owner = msg.sender;
        erc20Token = _erc20Token;
    }

    /**
     * @dev  modifier，限制只有所有者可以调用
     */
    modifier onlyOwner() {
        require(msg.sender == owner, "ERC20Wallet: caller is not the owner");
        _;
    }

    /**
     * @dev 接收 ERC20 代币。
     * 注意：这不是一个标准的 `receive` 函数，因为 ERC20 转账是通过调用 `transfer` 函数触发的。
     * 任何 ERC20 代币转账到这个合约地址，余额都会自动更新，我们这里只是提供一个查询余额的方法。
     */
    function getTokenBalance(address tokenAddress) public view returns (uint256) {
        IERC20 token = IERC20(tokenAddress);
        return token.balanceOf(address(this));
    }
    /**
     * @dev 从钱包中转出 ERC20 代币。
     * 注意：在调用此函数之前，合约所有者必须先调用 ERC20 代币的 `approve` 函数，
     * 授权这个钱包合约地址花费其代币。
     * @param tokenAddress ERC20 代币合约地址
     * @param to 接收代币的地址
     * @param value 转移的代币数量
     */
    function transferTokens(address tokenAddress, address to, uint256 value) public onlyOwner {
        require(to != address(0), "ERC20Wallet: transfer to the zero address");
        require(value > 0, "ERC20Wallet: transfer value must be greater than zero");

        IERC20 token = IERC20(tokenAddress);
        
        // 检查钱包合约是否有足够的余额
        uint256 walletBalance = token.balanceOf(address(this));
        require(walletBalance >= value, "ERC20Wallet: insufficient balance in wallet");

        // 执行转账
        bool success = token.transfer(to, value);
        require(success, "ERC20Wallet: token transfer failed");

        emit TokensTransferred(tokenAddress, to, value);
    }

    /**
     * @dev 允许合约所有者提款（提取钱包中的 ETH，与 ERC20 无关，但很实用）
     */
    function withdrawEth() public onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "ERC20Wallet: no ETH to withdraw");
        
        (bool success, ) = owner.call{value: balance}("");
        require(success, "ERC20Wallet: ETH transfer failed");
    }

    // 接收 ETH 的 fallback 函数
    receive() external payable {}
}