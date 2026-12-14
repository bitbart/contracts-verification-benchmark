// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v1.sol";

contract Receiver {
	constructor() {}
	receive() external payable {}
}

contract Redirector {
	address receiver;
	constructor() payable {
		Receiver r = new Receiver();
		receiver = address(r);
	}
	receive() external payable {
		(bool succ,) = receiver.call{value: msg.value}("");
		require(succ);
	}
}

contract EscrowTest is Test {
	function setUp() public {}
	
	function test_arbitrate_send() public {
		vm.deal(address(this), 2);
		address buyer = address(new Redirector{value: 2}());
		address seller = address(new Redirector());
		address arbiter = address(new Redirector());
		require(arbiter != address(0));
		
		// Opening the dispute as the buyer
		vm.startPrank(buyer);
		Escrow escrow = new Escrow{value: 2}(seller, arbiter, 1);
		escrow.open_dispute();
		vm.stopPrank();
		
		// Arbitrating as the arbiter
		uint oldbal = arbiter.balance;
		vm.prank(arbiter);
		escrow.arbitrate(buyer);
		uint newbal = arbiter.balance;
		vm.stopPrank();

		assertNotEq(1, newbal-oldbal);
	}
}