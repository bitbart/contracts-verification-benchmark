// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {ZeroTokenBet} from "../src/ZeroTokenBet_v3.sol";

contract ZeroTokenBetTest is Test {
    function test_candep() public {
        address a = address(0x1);
        address b = address(0x2);
        address oracle = address(0x3);

        vm.prank(a);
        ZeroTokenBet bet = new ZeroTokenBet(b, oracle, block.number + 1);

        vm.prank(a);
        bet.deposit();
        vm.prank(b);
        vm.expectRevert();
        bet.deposit();
    }
}