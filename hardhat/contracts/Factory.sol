// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

import "./Pool.sol";

contract Factory {
    Token GerdaCoin;
    Token KrendelCoin;
    Token RTKCoin;
    Token Professional; // = LP
    address Tom;
    address Ben;
    address Rick;

    Pool[] pools;

    constructor(Token tok1, Token tok2, Token tok3, Token tok4, Pool pool1, Pool pool2) {
        GerdaCoin = tok1;
        KrendelCoin = tok2;
        RTKCoin = tok3;
        Professional = tok4;
        pools.push(pool1);
        pools.push(pool2);
    }

    function createPool(Token tok1, Token tok2, uint amount1, uint amount2) public {
        Pool pool = new Pool(tok1, tok2, Professional, msg.sender, amount1, amount2);
        pools.push(pool);
    }

    function getPools() public view returns(Pool[] memory){
        return pools;
    }

    function getFactory() public view returns(Token gerda, Token krendel, Token rtk, Token lp, address tom, address ben, address rick, Pool[] memory Pools){
        return(GerdaCoin, KrendelCoin, RTKCoin, Professional, Tom, Ben, Rick, getPools());
    }

}
