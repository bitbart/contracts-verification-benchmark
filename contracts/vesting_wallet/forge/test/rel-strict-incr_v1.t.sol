// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {VestingWallet} from "../src/VestingWallet_v1.sol";

contract VestingWalletTest is Test {

	function setUp() public {
	}
	
	function rel_strict_incr(uint64 bal, uint64 time) public {
		vm.deal(address(this), bal);
		VestingWallet w = new VestingWallet{value: bal}(address(this), uint64(block.timestamp), time);
		uint r1 = w.releasable();
		skip(1);
		uint r2 = w.releasable();
		skip(1);
		uint r3 = w.releasable();
		assertLe(r2, r1);
		assertLe(r3, r2);
	}
}