// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v2.sol";

contract EOA { receive() external payable { } }

contract EscrowTest is Test {
    function test_no_send_in_agree(address buyer, address seller) public {
        address arbiter = address(new EOA());
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        uint oldbal = arbiter.balance;
        vm.startPrank(buyer);
        vm.deal(buyer, 10);
        Escrow escrow = new Escrow{value: 5}(seller, arbiter, 2);
        vm.stopPrank();
        vm.startPrank(arbiter);
        vm.assumeNoRevert();
        escrow.arbitrate(seller);
        vm.stopPrank();
        uint newbal = arbiter.balance;
        assertGt(newbal, oldbal);
    }
}