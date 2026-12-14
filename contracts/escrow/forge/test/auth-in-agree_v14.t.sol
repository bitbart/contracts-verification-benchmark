// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v14.sol";

contract EscrowTest is Test {
    function test_auth_in_agree(address buyer, address seller, address arbiter, address someoneElse) public {
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        vm.assume(someoneElse != address(0));
        vm.deal(buyer, 10);

        vm.prank(buyer);
        Escrow escrow = new Escrow{value: 5}(seller, arbiter, 2);
        
        vm.prank(someoneElse);
        vm.assumeNoRevert();
        escrow.redeem();
    }
}