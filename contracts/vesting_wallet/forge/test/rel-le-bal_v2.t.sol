// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {VestingWallet} from "../src/VestingWallet_v2.sol";

contract EOA { receive() external payable { } }

contract VestingWalletTest is Test {
	
	function setUp() public {}

	function test_rel_le_bal() public {
		address a = address(new EOA());
		vm.prank(a);
		vm.deal(a, 100);
		VestingWallet w = new VestingWallet{value: 100}(a, uint64(block.timestamp), 200);
		skip(50);
		w.release();
		skip(50);
		assert(address(w).balance > w.releasable());
	}
}