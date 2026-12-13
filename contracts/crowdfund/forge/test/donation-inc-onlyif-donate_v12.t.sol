// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v12.sol";

contract Attacker1 {
    address attacker2;

    constructor() payable {}

    function setAttacker2(address a) public { attacker2 = a; }

    receive() external payable {
        Attacker2(attacker2).attack(msg.sender);
    }
}

contract Attacker2 {
    address attacker1;

    constructor() payable {}

    function setAttacker1(address a) public { attacker1 = a; }

    function attack(address victim) public {
        Crowdfund(victim).donate{value: 1}();
    }
}

contract CrowdfundTest is Test {
    function test_donation_inc_onlyif_donate() public {
        vm.deal(address(this), 100);
        Attacker1 a1c = new Attacker1{value: 50}();
        Attacker2 a2c = new Attacker2{value: 50}();
        address a1 = address(a1c);
        address a2 = address(a2c);
        a1c.setAttacker2(a2);
        a2c.setAttacker1(a1);

        vm.prank(a1);
        Crowdfund cc = new Crowdfund(payable(a1), block.number+1, 100);

        uint donationBefore = cc.donation(a2);

        vm.roll(block.number+2);

        vm.prank(a1);
        cc.donate{value: 50}();
        vm.prank(a1);
        cc.reclaim();

        uint donationAfter = cc.donation(a2);

        assertGt(donationAfter, donationBefore);
    }
}