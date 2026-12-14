// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v5.sol";

contract EOA {receive() external payable { } }
 
contract CrowdfundTest is Test {
    function test_goal_not_change() public {
        address payable owner = payable(address(new EOA()));
        address payable donor = payable(address(new EOA()));
        address payable attacker = payable(address(new EOA()));

        uint oldGoal = 100;
        uint newGoal = 50;

        vm.deal(donor, 98);
        vm.deal(attacker, 1);

        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, oldGoal);

        vm.prank(donor);
        crowdfund.donate{value: 98}();
        vm.prank(attacker);
        crowdfund.donate{value: 1}();

        vm.roll(block.timestamp+2);

        vm.prank(attacker);
        crowdfund.reclaim();

        vm.prank(owner);
        crowdfund.setGoal(newGoal);

        vm.prank(owner);
        crowdfund.withdraw();
    }
}