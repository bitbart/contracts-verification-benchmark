// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {VestingWallet} from "../src/VestingWallet_v4.sol";

contract EOA { receive() external payable { } }

contract VestingWalletTest is Test {
	
	function setUp() public {}

	function test_ext_release_rel()  public {
		address a = address(new EOA());
		vm.deal(a, 100);
		vm.prank(a);
		VestingWallet w = new VestingWallet{value: 100}(a, uint64(block.timestamp)+1, 200);
		skip(100);
		uint releasable = w.releasable();
		uint oldbal = a.balance;
		w.release();
		uint newbal = a.balance;
		assertNotEq(newbal-oldbal, releasable);
	}
}