// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v8.sol";

contract EscrowTest is Test {
    function test_dispute_if_agree(address buyer, address seller, address arbiter) public {
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        vm.assume(buyer != arbiter);

		// Failing to open the dispute as the buyer
		vm.startPrank(buyer);
        vm.deal(buyer, 2);
		Escrow escrow = new Escrow{value: 2}(seller, arbiter, 1);
        vm.expectRevert();
		escrow.open_dispute();
    }
}