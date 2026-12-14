// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v8.sol";

contract EscrowTest is Test {
    function auth_in_agree(address buyer, address seller, address arbiter) public {
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        vm.assume(buyer != arbiter);

		vm.startPrank(buyer);
        vm.deal(buyer, 2);
		Escrow escrow = new Escrow{value: 2}(seller, arbiter, 1);
        escrow.approve_payment();
        Escrow.State currentState = Escrow.State(uint8(uint256(vm.load(address(escrow), bytes32(uint256(0))))));
        vm.assume(currentState == Escrow.State.AGREE);
        vm.stopPrank();
        vm.prank(arbiter);
        vm.assumeNoRevert();
		escrow.open_dispute();
    }
}