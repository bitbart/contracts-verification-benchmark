// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v21.sol";
 
contract CrowdfundTest is Test {
    function test_donate_not_revert_overflow() public {
        Crowdfund cc = new Crowdfund(payable(address(0x1)), block.number+1, 1);
        vm.deal(address(this), 1);
        vm.expectRevert();
        cc.donate{value: 1}();
    }
}