// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v6.sol";

contract EOA { receive() external payable { } }

contract CrowdfundTest is Test {
    function test_wd_transfer_to_owner() public {
        address payable owner = payable(address(new EOA()));
        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 1);

        address payable donor = payable(address(new EOA()));
        vm.deal(donor, 1);
        vm.prank(donor);
        crowdfund.donate{value: 1}();

        vm.roll(block.timestamp+100);

        uint cBal = address(crowdfund).balance;

        uint oldBal = owner.balance;
        crowdfund.withdraw(donor);
        uint newBal = owner.balance;

        assertNotEq(newBal-oldBal, cBal);
    }
}