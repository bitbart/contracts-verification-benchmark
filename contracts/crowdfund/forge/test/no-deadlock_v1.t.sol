// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v1.sol";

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
	
	function test_no_deadlock() public {
		NoReceive mc = new NoReceive();
		address payable m = payable(address(mc));
		vm.deal(address(this), 2);
		vm.deal(m, 3);
		Crowdfund cc = new Crowdfund(m, block.number+1, 3);
		cc.donate{value: 2}();
		vm.startPrank(m);
		cc.donate{value: 2}();
		vm.roll(block.number + 3);
		(bool s1,) = address(cc).call(abi.encodeCall(Crowdfund.reclaim, ()));
	    (bool s2,) = address(cc).call(abi.encodeCall(Crowdfund.withdraw, ()));
	    (bool s3,) = address(cc).call{value: 1}(abi.encodeCall(Crowdfund.donate, ()));
	    assertFalse(s1 || s2 || s3);
	}
}