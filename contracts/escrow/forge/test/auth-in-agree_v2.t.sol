// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v2.sol";

contract EscrowTest is Test {
    function test_auth_in_agree(address buyer, address seller, address arbiter) public {
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        vm.startPrank(buyer);
        vm.deal(buyer, 10);
        Escrow escrow = new Escrow{value: 5}(seller, arbiter, 2);
        vm.stopPrank();
        vm.startPrank(arbiter);
        vm.assumeNoRevert();
        escrow.arbitrate(seller);
        vm.stopPrank();
    }
}