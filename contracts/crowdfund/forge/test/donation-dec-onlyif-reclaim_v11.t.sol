// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v11.sol";

contract EOA { receive() external payable { } }

contract CrowdfundTest is Test {
    function test_donation_dec_onlyif_reclaim() public {
        address payable owner = payable(address(new EOA()));
        address payable donor = payable(address(new EOA()));
        address payable attacker = payable(address(new EOA()));

        vm.deal(donor, 1);
        vm.deal(attacker, 1);

        Crowdfund cc = new Crowdfund(owner, block.timestamp+1, 1);

        vm.prank(donor);
        cc.donate{value: 1}();

        vm.prank(attacker);
        cc.donate{value: 1}();

        uint oldDon = cc.donation(attacker);
        vm.prank(attacker);
        cc.clawback();
        uint newDon = cc.donation(attacker);
        
        assertLt(newDon, oldDon);
    }
}