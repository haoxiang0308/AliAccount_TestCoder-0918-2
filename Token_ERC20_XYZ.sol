// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SimpleToken
 * @dev Very simple ERC20 Token example, where all tokens are pre-assigned to the creator.
 * Note they can later distribute these tokens as they wish using `transfer` and other
 * `ERC20` functions.
 */
contract SimpleToken {
    mapping(address => uint256) private _balances;

    mapping(address => bool) private _isExcludedFromFee;

    mapping(address => mapping(address => uint256)) private _allowances;

    uint256 private _totalSupply;
    uint8 private _decimals;
    string private _symbol;
    string private _name;

    // Fee variables
    uint256 public buyFee;
    uint256 public sellFee;
    address public feeRecipient;

    // Events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event FeeExcluded(address indexed account);
    event FeeIncluded(address indexed account);

    constructor(string memory name_, string memory symbol_, uint8 decimals_, uint256 totalSupply_, uint256 buyFee_, uint256 sellFee_, address feeRecipient_) {
        _name = name_;
        _symbol = symbol_;
        _decimals = decimals_;
        _totalSupply = totalSupply_ * 10 ** decimals_;
        _balances[msg.sender] = _totalSupply;
        buyFee = buyFee_;
        sellFee = sellFee_;
        feeRecipient = feeRecipient_;
        _isExcludedFromFee[msg.sender] = true;

        emit Transfer(address(0), msg.sender, _totalSupply);
    }

    function name() public view returns (string memory) {
        return _name;
    }

    function symbol() public view returns (string memory) {
        return _symbol;
    }

    function decimals() public view returns (uint8) {
        return _decimals;
    }

    function totalSupply() public view returns (uint256) {
        return _totalSupply;
    }

    function balanceOf(address account) public view returns (uint256) {
        return _balances[account];
    }

    function isExcludedFromFee(address account) public view returns (bool) {
        return _isExcludedFromFee[account];
    }

    function excludeFromFee(address account) public {
        require(msg.sender == feeRecipient, "Caller is not the fee recipient");
        _isExcludedFromFee[account] = true;
        emit FeeExcluded(account);
    }

    function includeInFee(address account) public {
        require(msg.sender == feeRecipient, "Caller is not the fee recipient");
        _isExcludedFromFee[account] = false;
        emit FeeIncluded(account);
    }

    function transfer(address to, uint256 amount) public returns (bool) {
        _transfer(msg.sender, to, amount);
        return true;
    }

    function allowance(address owner, address spender) public view returns (uint256) {
        return _allowances[owner][spender];
    }

    function approve(address spender, uint256 amount) public returns (bool) {
        _approve(msg.sender, spender, amount);
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) public returns (bool) {
        uint256 currentAllowance = _allowances[from][msg.sender];
        require(currentAllowance >= amount, "ERC20: transfer amount exceeds allowance");
        unchecked {
            _approve(from, msg.sender, currentAllowance - amount);
        }
        _transfer(from, to, amount);
        return true;
    }

    function increaseAllowance(address spender, uint256 addedValue) public returns (bool) {
        _approve(msg.sender, spender, _allowances[msg.sender][spender] + addedValue);
        return true;
    }

    function decreaseAllowance(address spender, uint256 subtractedValue) public returns (bool) {
        uint256 currentAllowance = _allowances[msg.sender][spender];
        require(currentAllowance >= subtractedValue, "ERC20: decreased allowance below zero");
        unchecked {
            _approve(msg.sender, spender, currentAllowance - subtractedValue);
        }
        return true;
    }

    function _transfer(address sender, address recipient, uint256 amount) internal {
        require(sender != address(0), "ERC20: transfer from the zero address");
        require(recipient != address(0), "ERC20: transfer to the zero address");

        uint256 senderBalance = _balances[sender];
        require(senderBalance >= amount, "ERC20: transfer amount exceeds balance");

        uint256 fee = 0;
        if (!_isExcludedFromFee[sender] && !_isExcludedFromFee[recipient]) {
            if (sender == feeRecipient || recipient == feeRecipient) {
                // No fee for transfers involving the fee recipient
            } else {
                // Determine if it's a buy or sell
                // This is a simplified determination. In practice, you might need to check the pair address.
                if (_balances[recipient] == 0) {
                    // Likely a buy
                    fee = (amount * buyFee) / 1000;
                } else {
                    // Likely a sell
                    fee = (amount * sellFee) / 1000;
                }
            }
        }

        uint256 amountAfterFee = amount - fee;
        unchecked {
            _balances[sender] = senderBalance - amount;
            _balances[recipient] += amountAfterFee;
            if (fee > 0) {
                _balances[feeRecipient] += fee;
            }
        }

        emit Transfer(sender, recipient, amountAfterFee);
        if (fee > 0) {
            emit Transfer(sender, feeRecipient, fee);
        }
    }

    function _approve(address owner, address spender, uint256 amount) internal {
        require(owner != address(0), "ERC20: approve from the zero address");
        require(spender != address(0), "ERC20: approve to the zero address");

        _allowances[owner][spender] = amount;
        emit Approval(owner, spender, amount);
    }
}