// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v14.sol";

contract Selfdestructor {
	constructor() payable {}
	function destroy(address payable target) public {
		selfdestruct(target);
	}
}

contract EOA { receive() external payable { } }


contract CrowdfundTest is Test {
    function test_donate_bal_inc() public {
        address payable owner = payable(address(new EOA()));
        address donor = address(new EOA());
        
        vm.deal(payable(donor), 1);
        vm.deal(address(this), 1);
        Selfdestructor attacker = new Selfdestructor{value: 1}();

        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 1);

        attacker.destroy(payable(address(crowdfund)));

        uint oldBal = address(crowdfund).balance;
        vm.prank(donor);
        crowdfund.donate{value: 1}();
        uint newBal = address(crowdfund).balance;
        assertLt(newBal, oldBal);
    }
}