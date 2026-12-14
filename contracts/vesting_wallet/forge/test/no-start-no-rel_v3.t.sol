// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {VestingWallet} from "../src/VestingWallet_v3.sol";

contract EOA { receive() external payable { } }

contract VestingWalletTest is Test {
	
	function setUp() public {}
	
	function test_no_start_no_rel() public {
		vm.deal(address(this), 100);
		VestingWallet w = new VestingWallet{value: 100}(address(this), uint64(block.timestamp+1), 200);
		assertNotEq(w.releasable(), 0);
	}
}