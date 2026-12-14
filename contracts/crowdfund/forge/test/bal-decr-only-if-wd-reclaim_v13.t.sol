// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v13.sol";

contract EOA { receive() external payable { } }
 
contract CrowdfundTest is Test {
    function test_bal_decr_only_if_wd_reclaim() public {
        address payable owner = payable(address(new EOA()));
        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 1);

        address payable donor = payable(address(new EOA()));
        vm.deal(donor, 2);
        vm.prank(donor);
        crowdfund.donate{value: 1}();

        vm.roll(block.timestamp+100);

        uint oldBal = address(crowdfund).balance;

        vm.prank(donor);
        crowdfund.donate{value: 1}();

        uint newBal = address(crowdfund).balance;

        assertLt(newBal, oldBal);
    }
}