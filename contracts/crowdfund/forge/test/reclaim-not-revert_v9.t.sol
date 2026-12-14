// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v9.sol";
 
contract A {
    receive() external payable {  }
}
 
contract CrowdfundTest is Test {
 
    Crowdfund public c;
    uint end_donate;
    uint goal;
 
    function setUp() public {
        address payable owner = payable(address(this));
        end_donate = block.number + 10;
        goal = 100 ether;
        c = new Crowdfund(owner, end_donate, goal);
    }
 
    function test_reclaim_not_revert() public {
        A _A = new A();
 
        vm.roll(end_donate - 10);
 
        vm.deal(address(_A), 1 ether);
        vm.prank(address(_A));
        c.donate{value: 1 ether}();
 
        vm.roll(end_donate + 1);
        assert(address(c).balance < goal);
 
        assert(block.number > end_donate);
        assert(address(c).balance < goal);
        
        vm.startPrank(address(_A));
        vm.expectRevert();
        c.reclaim();
    }
 
}