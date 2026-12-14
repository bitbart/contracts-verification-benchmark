// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v9.sol";

contract EOA { receive() external payable { } }

contract EscrowTest is Test {
	function setUp() public {}
	
	function test_redeem_send(bool isSeller) public {
		address buyer = address(new EOA());
		address seller = address(new EOA());
		address arbiter = address(new EOA());
		require(arbiter != address(0));
		require(arbiter != seller);
		require(arbiter != buyer);
		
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