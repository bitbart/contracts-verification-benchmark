// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;

import {Test} from "forge-std/Test.sol";
import {ZeroTokenBet} from "../src/ZeroTokenBet_v10.sol";

contract ZeroTokenBetTest is Test {
    function test_cb_gte0() public {
        address a = address(0x1);
        address b = address(0x2);
        address oracle = address(0x3);

        vm.prank(a);
        ZeroTokenBet bet = new ZeroTokenBet(b, oracle, block.number + 1);

        skip(1);
        vm.prank(a);
        bet.timeout();

        int balance_c = int256(uint256(vm.load(address(bet), bytes32(uint256(4)))));
        assertLt(balance_c, 0);
    }
}
