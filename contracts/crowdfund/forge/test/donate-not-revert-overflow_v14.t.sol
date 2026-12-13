// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v14.sol";

contract NoReceive {
	constructor() payable {
	}
	
	receive() external payable {
		require(false);
	}
}

contract CrowdfundTest is Test {
    function test_donate_not_revert_overflow() public {
        address payable owner = payable(address(new NoReceive()));
        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 1);
        vm.deal(address(this), 2);
        vm.expectRevert();
        crowdfund.donate{value: 2}();
    }
}