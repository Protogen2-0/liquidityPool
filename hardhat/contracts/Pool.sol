// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

import "./Token.sol";

contract Pool {
    Token public token1;
    Token public token2;
    Token tokenLP;

    address owner;

    constructor(Token tok1, Token tok2, Token lp, address ownr, uint amount1, uint amount2){
        token1 = tok1;
        token2 = tok2;
        tokenLP = lp;
        owner = ownr;
        token1.transfer(msg.sender, address(this), amount1 * 10 ** 12);
        token2.transfer(msg.sender, address(this), amount2 * 10 ** 12);
    } 

    function getTokenETH(Token token) public view returns(uint token1ETH){
        return token.balanceOf(address(this)) / token.ETHCost();
    }
    
    function swapToken(Token token, uint amount) public returns(bool){
        if(address(token1) == address(token)){
            token2.transfer(address(this), msg.sender, ( ( amount * token1.ETHCost() * getTokenETH(token2) ) / ( token2.ETHCost() * getTokenETH(token1) ) ) );
            token1.transfer(msg.sender, address(this), amount);
            return true;
        } else if(address(token2) == address(token)) {
            token1.transfer(address(this), msg.sender, ( ( amount * token2.ETHCost() * getTokenETH(token1) ) / ( token1.ETHCost() * getTokenETH(token2) ) ) );
            token2.transfer(msg.sender, address(this), amount);
            return true;
        } else 
            return false;
    }

    function swapTokens(Token tokA, Token tokB, uint amount) public returns(bool){
        // mainly used in rounting which i havent finished
    }

    function liquidate(Token token, uint amount) public returns(bool){
        if(address(token1) == address(token)){
            token1.transfer(msg.sender, address(this), amount);
            tokenLP.mint(msg.sender, amount * token1.ETHCost() / tokenLP.ETHCost());
            return true;
        } else if(address(token2) == address(token)){
            token2.transfer(msg.sender, address(this), amount);
            tokenLP.mint(msg.sender, amount * token2.ETHCost() / tokenLP.ETHCost());
            return true;
        } else
            return false;
    }

    function getPool() public view returns(Token tok1, Token tok2, Token lp, address ownr, uint token1ETH, uint token2ETH, uint token1ETHCost, uint token2EThCost, uint tokenlpETHCost){
        return( token1, token2, tokenLP, owner, getTokenETH(token1), getTokenETH(token2), token1.ETHCost(), token2.ETHCost(), tokenLP.ETHCost());
    }

}