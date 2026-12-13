// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v6.sol";

contract EOA { receive() external payable {} }

contract NoReceive {
	constructor() payable {
	}
	
	receive() external payable {
		require(false);
	}
}

contract CrowdfundTest is Test {
	function setUp() public {
	}
	
	function test_wd_not_revert_EOA() public {
		address payable m = payable(address(new EOA()));
        address payable a = payable(address(new NoReceive()));
		vm.deal(address(this), 2);
		vm.deal(m, 3);
		Crowdfund cc = new Crowdfund(m, block.number+1, 3);
		cc.donate{value: 2}();
		vm.prank(m);
		cc.donate{value: 2}();
		vm.roll(block.number + 3);
		vm.expectRevert();
		vm.prank(m);
		cc.withdraw(a);
	}
}