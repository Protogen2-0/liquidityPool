// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Token is ERC20{

    uint public ETHCost;
    uint8 decimals_ = 12;

    constructor(uint ETHCost_, uint amount, string memory name, string memory symbol) ERC20(name, symbol){
        super._mint(msg.sender, amount * 10**12);
        ETHCost = ETHCost_ / 1e6;
    }

    function decimals() public view override returns(uint8){
        return decimals_;
    }

    function mint(address to, uint amount) public{
        super._mint(to, amount);
    }

    function burn(address from, uint amount) public{
        super._burn(from, amount);
    }

    function transfer(address from, address to, uint amount) public{
        super._transfer(from, to, amount);
    }
}