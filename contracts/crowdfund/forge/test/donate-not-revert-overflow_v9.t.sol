// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v9.sol";

contract NoReceive {
	constructor() payable {
	}
	
	receive() external payable {
		require(false);
	}
}

contract CrowdfundTest is Test {
    function test_donate_not_revert_overflow() public {
        address payable attacker = payable(address(new NoReceive()));
        address payable owner = payable(address(0x1));
        vm.assume(attacker != owner);
        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 1);
        vm.deal(attacker, 2);
        vm.expectRevert();
        vm.prank(attacker);
        crowdfund.donate{value: 2}();
    }
}