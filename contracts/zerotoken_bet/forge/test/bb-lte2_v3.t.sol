// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {ZeroTokenBet} from "../src/ZeroTokenBet_v3.sol";

contract ZeroTokenBetTest is Test {
    function test_bb_lte2() public {
        address a = address(0x1);
        address b = address(0x2);
        address oracle = address(0x3);

        // Create contract
        vm.prank(a);
        ZeroTokenBet bet = new ZeroTokenBet(b, oracle, block.number + 1);

        // a deposits
        vm.prank(a);
        bet.deposit();

        // b wins
        vm.prank(oracle);
        bet.win(b);

        int balance_b = int256(uint256(vm.load(address(bet), bytes32(uint256(6)))));
        assertGt(balance_b, 2);
    }
}