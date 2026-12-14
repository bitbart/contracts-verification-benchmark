// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow_v13.sol";

contract EOA { receive() external payable { } }

contract EscrowTest is Test {
    function test_auth_in_agree() public {
        address buyer       = address(new EOA());
        address seller      = address(new EOA());
        address arbiter     = address(new EOA());
        address someoneElse = address(new EOA());
        vm.deal(buyer, 10);

        vm.prank(buyer);
        Escrow escrow = new Escrow{value: 5}(seller, arbiter, 2);

        vm.prank(buyer);
        escrow.open_dispute();

        vm.prank(arbiter);
        escrow.arbitrate(seller);
        
        vm.prank(someoneElse);
        vm.assumeNoRevert();
        escrow.redeem();
    }
}