// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v1.sol";

// Fail: revert

contract Receiver {
	constructor() {}
	receive() external payable {}
}

contract Redirector {
	address receiver;
	constructor(address r) { receiver = r; }
	receive() external payable { (bool succ,) = receiver.call{value: msg.value}(""); require(succ, "external call"); }
}

contract CrowdfundTest is Test {
	function setUp() public {}
	
	function test_wd_full_balance() public {
		Receiver a = new Receiver();
		Redirector b = new Redirector(address(a));
		vm.roll(1);
		Crowdfund c = new Crowdfund(payable(address(b)), 2, 100);
		vm.deal(address(this), 101);
		uint oldbal = address(b).balance;
		c.donate{value: 101}();
		vm.prank(address(b));
		uint cbal = address(c).balance;
		vm.roll(3);
		c.withdraw();
		uint newbal = address(b).balance;
		assertNotEq(newbal - oldbal, cbal);
	}
}