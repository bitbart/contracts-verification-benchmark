// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v4.sol";

contract EOA { receive() external payable { } }

contract EscrowTest is Test {
    function test_redeem_send() public {
        address seller = address(new EOA());
        address buyer = address(new EOA());
        address arbiter = address(new EOA());
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        vm.deal(buyer, 10);

        address someoneElse = address(new EOA());

        vm.prank(buyer);
        Escrow escrow = new Escrow{value: 5}(seller, arbiter, 2);
        
        uint oldbalb = buyer.balance;
        uint oldbals = seller.balance;
        vm.assume(someoneElse != seller);
        vm.assume(someoneElse != buyer);

        vm.prank(buyer);
        escrow.open_dispute();

        vm.prank(arbiter);
        escrow.arbitrate(someoneElse);

        vm.prank(someoneElse);
        escrow.redeem();

        uint newbalb = buyer.balance;
        uint newbals = seller.balance;
        assertEq(newbalb, oldbalb);
        assertEq(newbals, oldbals);
    }
}