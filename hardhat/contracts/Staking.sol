// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

import "./Token.sol";

contract Staking {
    Token tokenLP;
    
    mapping(address => uint) lastRewardTime;
    mapping(address => uint) countLP;

    constructor(Token lp){
        tokenLP = lp;
    }

    function deposit(uint amount) public {
        if(countLP[msg.sender] == 0){
            lastRewardTime[msg.sender] = block.timestamp;
        }
        countLP[msg.sender] += amount;
        tokenLP.transfer(msg.sender, address(this), amount);
    }

    function withdraw() public {
        uint RW = countLP[msg.sender] * 
                  (block.timestamp - lastRewardTime[msg.sender]) * 
                  /* rewardPerSecond */ 1 * 
                  ( countLP[msg.sender] / tokenLP.balanceOf(address(this)) + 1 ) *
                  ( 
                    ( ( (block.timestamp - lastRewardTime[msg.sender]) / 30 days ) / 20 /* (* 0,05) */ )
                    + 1
                  );
        lastRewardTime[msg.sender] = block.timestamp;
        tokenLP.mint(msg.sender, RW);
    }

    function getStacking() public view returns(Token lp, uint LastRewardTime, uint CountLP, uint RW, uint contractBal){
        return (tokenLP,
                lastRewardTime[msg.sender], 
                countLP[msg.sender], 
                countLP[msg.sender] * (block.timestamp - lastRewardTime[msg.sender]) * 
                    /* rewardPerSecond */ 1 * 
                    ( countLP[msg.sender] / tokenLP.balanceOf(address(this)) + 1 ) *
                    ( 
                        ( ( (block.timestamp - lastRewardTime[msg.sender]) / 30 days ) / 20 /* (* 0,05) */ )
                        + 1
                    ), 
                tokenLP.balanceOf(address(this)) 
                );
    }
}