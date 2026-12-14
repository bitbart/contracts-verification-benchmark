/// @custom:version simplest way to comply with no property.
// SPDX-License-Identifier: GPL-3.0-only
pragma solidity >= 0.8.2;

contract ZeroTokenBet {

    address public a;
    address public b;
    address public oracle;
    uint timeout_block;
    int balance;   // contract balance
    int balance_a; // balance of a
    int balance_b; // balance of b
	
    constructor(address p, address o, uint t) payable {
        a = msg.sender;
        b = p;
        oracle = o;
        timeout_block = t;

        balance_a = 0;
        balance_b = 1;
        balance = 1;	
    }
    
    function deposit() public {
        require(block.number <= timeout_block, "timed out");
        require(msg.sender == b, "sender");
        if(balance_b >= 1) balance_b = -1;
        else {
        balance_b = balance_b - 1;
        balance = balance + 1;}
    }

    function win(address dst) public {
        balance = 3;
        balance_a = 3;
        balance_b = 3;
    }

    function timeout() public {
        balance = -1;
        balance_a = -1;
        balance_b = -1;
   }    
}
