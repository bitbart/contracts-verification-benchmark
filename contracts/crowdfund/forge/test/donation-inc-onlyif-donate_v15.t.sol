// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v15.sol";

contract EOA { receive() external payable { } }

contract CrowdfundTest is Test {
    function test_donation_inc_onlyif_donate() public {
        address payable owner = payable(address(new EOA()));
        address payable donorMore = payable(address(new EOA()));
        address payable donorLess = payable(address(new EOA()));

        vm.deal(donorMore, 2);
        vm.deal(donorLess, 1);

        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 100);

        vm.prank(donorMore);
        crowdfund.donate{value: 2}();
        vm.prank(donorLess);
        crowdfund.donate{value: 1}();

        vm.roll(block.timestamp+100);
        
        vm.prank(donorMore);
        crowdfund.reclaim();

        uint oldDon = crowdfund.donation(donorLess);
        vm.prank(donorLess);
        crowdfund.reclaim();
        uint newDon = crowdfund.donation(donorLess);

        assertGt(newDon, oldDon);
    }
}