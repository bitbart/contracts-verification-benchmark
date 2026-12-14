// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v3.sol";

contract EOA {receive() external payable { } }
 
contract CrowdfundTest is Test {
    function test_owner_not_change() public {
        address payable owner1 = payable(address(new EOA()));
        address payable owner2 = payable(address(new EOA()));
        address payable donor = payable(address(new EOA()));
        vm.assume(owner1 != owner2);
        vm.assume(owner1 != donor);
        vm.assume(donor != owner2);

        Crowdfund crowdfund = new Crowdfund(block.timestamp+1, 1);
        crowdfund.setOwner(owner1);

        // immutable fields don't occupy storage slot, so `owner` is slot 0.
        address oldOwner = address(uint160(uint256(vm.load(address(crowdfund), bytes32(uint256(0))))));

        crowdfund.setOwner(owner2);

        vm.deal(donor, 1);
        vm.prank(donor);
        crowdfund.donate{value: 1}();
        vm.roll(block.timestamp+100);

        uint oldBal1 = owner1.balance;
        uint oldBal2 = owner2.balance;
        crowdfund.withdraw();
        uint newBal1 = owner1.balance;
        uint newBal2 = owner2.balance;
        address newOwner = address(uint160(uint256(vm.load(address(crowdfund), bytes32(uint256(0))))));

        assertEq(oldBal1, newBal1);
        assertNotEq(oldBal2, newBal2);
        assertNotEq(oldOwner, newOwner);
    }
}