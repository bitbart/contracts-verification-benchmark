/// @custom:version all methods but `deposit` do nothing.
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
        require(balance >= 1, "no balance"); // needed for single run 
        require(balance_b >= 1, "b no balance");
        balance_b = balance_b - 1;
        balance = balance + 1;
    }

    function win(address dst) public view {
    }

    function timeout() public view {
   }    
}
