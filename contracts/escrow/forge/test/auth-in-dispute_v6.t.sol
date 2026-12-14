// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v6.sol";

contract EscrowTest is Test {
    function test_auth_in_dispute(address buyer, address seller, address arbiter) public {
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));


		// Opening the dispute as the buyer
		vm.startPrank(buyer);
        vm.deal(buyer, 2);
		Escrow escrow = new Escrow{value: 2}(seller, arbiter, 1);
		escrow.open_dispute();
		
		// Arbitrating as the buyer
        vm.assumeNoRevert();
		escrow.arbitrate(buyer);
    }
}