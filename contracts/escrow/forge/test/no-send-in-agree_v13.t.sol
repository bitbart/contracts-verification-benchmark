// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v13.sol";

contract EOA { receive() external payable { } }

contract EscrowTest is Test {
    function test_no_send_in_agree() public {
        address seller = address(new EOA());
        address buyer = address(new EOA());
        address arbiter = address(new EOA());
        vm.assume(buyer != address(0));
        vm.assume(seller != address(0));
        vm.assume(arbiter != address(0));
        vm.deal(buyer, 10);

        uint oldbal = seller.balance;

        // constructor: (AGREE, 0)
        vm.prank(buyer);
        Escrow escrow = new Escrow{value: 5}(seller, arbiter, 2);

        // dispute: (DISPUTE, 0)
        vm.prank(buyer);
        escrow.open_dispute();

        // arbitrate: (AGREE, seller)
        vm.prank(arbiter);
        escrow.arbitrate(seller);

        // redeem: (END, seller)
        vm.prank(seller);
        escrow.redeem();

        uint newbal = seller.balance;
        assertGt(newbal, oldbal);
    }
}