// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v21.sol";

contract Selfdestructor {
	constructor() payable {}
	function destroy(address payable target) public {
		selfdestruct(target);
	}
}

contract EOA { receive() external payable { } }

// a transaction `withdraw` is not reverted
// if the contract balance is greater than or equal to the goal,
// the donation phase has ended,
// and the `receiver` is an EOA.
contract CrowdfundTest is Test {
    function test_wd_not_revert() public {
		vm.roll(1);
		uint end = 2;
		uint goal = 1;

		EOA ownerc = new EOA();
		address payable owner = payable(address(ownerc));
		vm.deal(owner, goal);

		Selfdestructor sd = new Selfdestructor();
		vm.deal(payable(address(sd)), 100);

        Crowdfund cc = new Crowdfund(owner, end, goal);
		sd.destroy(payable(address(cc)));

		skip(100);

		assert(address(cc).balance >= goal);
		assert(block.timestamp >= end);

		vm.startPrank(owner);
		vm.expectRevert();
		cc.withdraw();
    }
}