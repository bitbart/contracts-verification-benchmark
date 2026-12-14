// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v11.sol";

contract Attacker1 {
    constructor() payable {}
}

contract Attacker2 {

    constructor() payable {}

    receive() external payable {
        Crowdfund(msg.sender).donate{value: address(this).balance}();
    }
}

contract CrowdfundTest is Test {
    function test_donation_inc_onlyif_donate() public {
        vm.deal(address(this), 100);
        Attacker1 a1c = new Attacker1{value: 50}();
        Attacker2 a2c = new Attacker2{value: 50}();
        address a1 = address(a1c);
        address a2 = address(a2c);

        vm.prank(a1);
        Crowdfund cc = new Crowdfund(payable(a1), block.number+1, 1);
        vm.prank(a1);
        cc.donate{value: 50}();

        vm.prank(a2);
        cc.donate{value: 2}();

        uint donationBefore = cc.donation(a2);

        vm.prank(a2);
        cc.clawback();

        uint donationAfter = cc.donation(a2);

        assertGt(donationAfter, donationBefore);
    }
}