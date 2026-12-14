// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.2;
 
import {Test} from "forge-std/Test.sol";
import {Crowdfund} from "../src/Crowdfund_v12.sol";

contract EOA {receive() external payable { } }
 
contract CrowdfundTest is Test {
    function test_no_donate_after_deadline() public {
        address payable owner = payable(address(new EOA()));
        Crowdfund crowdfund = new Crowdfund(owner, block.timestamp-1, 1);
        uint end_donate = uint256(vm.load(address(crowdfund), bytes32(uint256(0))));
        assert(end_donate < block.timestamp);
        vm.deal(payable(address(this)), 1);
        crowdfund.donate{value: 1}();
    }
}