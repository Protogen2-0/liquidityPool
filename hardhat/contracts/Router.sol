// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

import "./Factory.sol";

contract Router {
    Factory factory;

    constructor(Factory factory_){
        factory = factory_;
    }

    function swapToken(Token startToken, Token endToken, uint amount) public {
        Pool[] memory pools = factory.getPools();

        // finding if factory has pool which has both tokens:
        for(uint i; i < pools.length; i++){
            if( address(factory.getPools()[i] .token1()) == address(startToken) || address (factory.getPools()[i] .token2()) == address(endToken) &&
                address(factory.getPools()[i] .token2()) == address(startToken) || address (factory.getPools()[i] .token1()) == address(endToken) ){
                factory.getPools()[i].swapTokens(startToken, endToken, amount);
                return;
            }
        }

        // else trying to find 2+ pools in which we will swap tokens
        Token currentSwapToken = startToken;
        Token[] memory tokensToSwap;
        Pool[] memory poolsToSwap;
        for(uint i; i < pools.length; i++){
            if( address( factory.getPools()[i] .token1() ) == address(currentSwapToken) ){
                tokensToSwap[tokensToSwap.length] = currentSwapToken;    // analog to  tokensToSwap.push(currentSwapToken)
                poolsToSwap[poolsToSwap.length] = factory.getPools()[i]; // analog to  poolsToSwap.push(factory.getPools()[i])
                currentSwapToken = factory.getPools()[i] .token2();
            } else if( address( factory.getPools()[i] .token2() ) == address(currentSwapToken) ){
                tokensToSwap[tokensToSwap.length] = currentSwapToken;    // analog to  tokensToSwap.push(currentSwapToken)
                poolsToSwap[poolsToSwap.length] = factory.getPools()[i]; // analog to  poolsToSwap.push(factory.getPools()[i])
                currentSwapToken = factory.getPools()[i] .token1();
            }
            if( address(currentSwapToken) == address(endToken) ) {
                break;
            }
        }

        // scenario 1 : there is no pools that can swap tokens
        if( address(currentSwapToken) != address(endToken) ){
            return;
        }

        // scenario 2: can swap tokens
        uint amountToSwap = amount;
        for(uint i; i < poolsToSwap.length; i++){
            Pool pool = poolsToSwap[i];
            pool.swapTokens(tokensToSwap[i], tokensToSwap[i + 1], amountToSwap);
            // ...
            // amountToSwap = _;
        }
        
        // f*** routing, i dont care abt it
    }
}