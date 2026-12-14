// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {VestingWallet} from "../src/VestingWallet_v11.sol";

contract EOA { receive() external payable { } }

contract VestingWalletTest is Test {
	
	function setUp() public {}

	function test_rel_le_bal() public {
		vm.deal(address(this), 100);
		VestingWallet w = new VestingWallet{value: 100}(address(this), uint64(block.timestamp), 200);
		skip(199);
		assertLe(address(w).balance, w.releasable());
	}
}