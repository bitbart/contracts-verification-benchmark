// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v19.sol";

contract EOA { receive() external payable { } }

contract CrowdfundTest is Test {
    function test_donation_inc_onlyif_donate() public {
        address donor = address(new EOA());
        address payable owner = payable(address(new EOA()));

        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 1);

        vm.deal(donor, 1);
        vm.prank(donor); crowdfund.donate{value: 1}();
        vm.roll(block.timestamp+100);

        uint oldDon = crowdfund.donation(owner);
        crowdfund.withdraw();
        uint newDon = crowdfund.donation(owner);

        assertGt(newDon, oldDon);
    }
}