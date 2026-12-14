// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v5.sol";

contract EOA {receive() external payable { } }
 
contract CrowdfundTest is Test {
    function test_wd_onlyif_goal_reached() public {
        address payable owner = payable(address(new EOA()));
        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp-1, 1);
        assert(address(crowdfund).balance < 1);
        vm.prank(owner);
        crowdfund.withdraw();
    }
}