// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;

import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v1.sol";

// Fail: revert

contract B {
	address public c;

	constructor(address c_) payable {
		c = c_;
		Crowdfund(c).donate{value: 1}();
	}
	
	receive() external payable {
	}
	
	function reclaim() public {
		Crowdfund(c).reclaim();
	}
}

contract A {
	B public b;
	address public c;
	
	constructor(address c_) payable {
		c = c_;
		b = new B{value: msg.value/2}(c);
	}
	
	receive() external payable {
		b.reclaim();
	}
}

contract CrowdfundTest is Test {
	function setUp() public {
	}
	
	function test_donation_dec_onlyif_reclaim() public {
		vm.deal(payable(address(this)), 100);
		vm.roll(1);
		Crowdfund cc = new Crowdfund(payable(address(this)), 2, 500);
		address c = address(cc);
		A ac = new A{value: 90}(c);
		address a = address(ac);
		address b = address(ac.b());
		vm.startPrank(a);
		cc.donate{value: 10}();
		uint bDonBefore = cc.donation(b);
		vm.roll(3);
		cc.reclaim();
		uint bDonAfter = cc.donation(b);
		assertNotEq(bDonBefore, bDonAfter);
		vm.stopPrank();
	}
}