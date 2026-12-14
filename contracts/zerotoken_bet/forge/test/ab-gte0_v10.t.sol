// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {ZeroTokenBet} from "../src/ZeroTokenBet_v10.sol";

contract ZeroTokenBetTest is Test {
    function test_ab_gte0() public {
        address a = address(0x1);
        address b = address(0x2);
        address oracle = address(0x3);

        // Create contract
        vm.prank(a);
        ZeroTokenBet bet = new ZeroTokenBet(b, oracle, block.number + 1);

        // a deposits
        skip(1);
        vm.prank(b);
        bet.timeout();

        int balance_a = int256(uint256(vm.load(address(bet), bytes32(uint256(5)))));
        assertLt(balance_a, 0);
    }
}