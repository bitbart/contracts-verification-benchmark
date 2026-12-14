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
	constructor() {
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
	
	function test_redeem_send(bool isSeller) public {
		address buyer = address(new Redirector());
		address seller = address(new Redirector());
		address arbiter = address(new Redirector());
		require(arbiter != address(0));
		
		// Opening the dispute as the buyer
		vm.startPrank(buyer);
		vm.deal(buyer, 2);
		Escrow escrow = new Escrow{value: 2}(seller, arbiter, 1);
		// escrow.open_dispute();
		
		vm.stopPrank();
		if(isSeller) {
			// Refunding as the seller
			vm.startPrank(seller);
			escrow.refund();
			vm.stopPrank();
		} else {
			// Approving as the buyer
			vm.startPrank(buyer);
			escrow.approve_payment();
			vm.stopPrank();
		}
		
		uint oldbal = isSeller ? buyer.balance : seller.balance;
		escrow.redeem();
		uint newbal = isSeller ? buyer.balance : seller.balance;
		
		assertNotEq(2, newbal-oldbal);
	}
}