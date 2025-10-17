// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyToken {
    // Token metadata
    string public name;
    string public symbol;
    uint8 public decimals;
    // Supply and ownership
    uint256 public totalSupply;
    address public owner;
    // Balances mapping
    mapping(address => uint256) public balances;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Mint(address indexed to, uint256 value);
    event Burn(address indexed from, uint256 value);

    // Custom error definitions (cheaper than require strings)
    error InvalidAddress();
    error NotOwner();
    error InsufficientBalance(uint256 available, uint256 required);

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    modifier validAddress(address _addr) {
        if (_addr == address(0)) revert InvalidAddress();
        _;
    }

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply
    ) {
        // Set token details
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        // Set the deployer as the contract owner
        owner = msg.sender;
        // Mint the initial supply to the owner’s address
        totalSupply = _initialSupply;
        balances[owner] = _initialSupply;
    }

    function transfer(
        address _to,
        uint256 _amount
    ) public validAddress(_to) returns (bool) {
        if (balances[msg.sender] < _amount)
            revert InsufficientBalance(balances[msg.sender], _amount);

        balances[msg.sender] -= _amount;
        balances[_to] += _amount;

        emit Transfer(msg.sender, _to, _amount);
        return true;
    }

    function mint(
        address _to,
        uint256 _amount
    ) public onlyOwner validAddress(_to) {
        totalSupply += _amount;
        balances[_to] += _amount;

        emit Mint(_to, _amount);
        emit Transfer(address(0), _to, _amount);
    }

    function burn(uint256 _amount) public {
        if (balances[msg.sender] < _amount)
            revert InsufficientBalance(balances[msg.sender], _amount);

        balances[msg.sender] -= _amount;
        totalSupply -= _amount;

        emit Burn(msg.sender, _amount);
        emit Transfer(msg.sender, address(0), _amount);
    }

    function balanceOf(address _account) public view returns (uint256) {
        return balances[_account];
    }
}
