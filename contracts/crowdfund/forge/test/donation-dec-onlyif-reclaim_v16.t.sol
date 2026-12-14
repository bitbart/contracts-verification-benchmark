// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v16.sol";

contract EOA { receive() external payable { } }
 
contract CrowdfundTest is Test {
    function test_donation_dec_onlyif_reclaim() public {
        address payable owner = payable(address(new EOA()));
        address donor = address(new EOA());
        vm.deal(donor, 100);

        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp+1, 100);

        vm.startPrank(donor);

        crowdfund.donate{value: 10}();
        uint oldDon = crowdfund.donation(donor);
        crowdfund.donate{value: 9}();
        uint newDon = crowdfund.donation(donor);

        vm.stopPrank();

        assertLt(newDon, oldDon);
    }
}