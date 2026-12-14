// SPDX-License-Identifier: GPL-3.0-only
pragma solidity >= 0.8.2;


/// @custom:version if `goal` is reached and the donation phase has not ended and the balance of the contract minus donation[A] is more than the goal, then A can clawback his funds.
contract Crowdfund {
    uint immutable end_donate;    // last block in which users can donate
    uint immutable goal;          // amount of ETH that must be donated for the crowdfunding to be succesful
    address immutable owner;      // receiver of the donated funds
    mapping(address => uint) public donation;

    constructor (address payable owner_, uint end_donate_, uint256 goal_) {
        owner = owner_;
        end_donate = end_donate_;
	    goal = goal_;	
    }
    
    function donate() public payable {
        require(block.number <= end_donate, "end donate");
        donation[msg.sender] += msg.value;
    }

    function withdraw() public {
        require(block.number > end_donate, "end donate");
        require(address(this).balance >= goal, "goal");

        (bool succ,) = owner.call{value: address(this).balance}("");
        require(succ, "external call");
    }
    
    function reclaim() public { 
        require(block.number > end_donate, "end donate");
        require(address(this).balance < goal, "goal");
        require(donation[msg.sender] > 0, "donation");

        uint amount = donation[msg.sender];
        donation[msg.sender] = 0;

        (bool succ,) = msg.sender.call{value: amount}("");
        require(succ, "external call");
    }

    function clawback() public {
        require(block.number <= end_donate);
        require(donation[msg.sender] > 0);

        require(address(this).balance - donation[msg.sender] >= goal, "would unreach goal");

        uint amount = donation[msg.sender];
        donation[msg.sender] = 0;

        (bool succ,) = msg.sender.call{value: amount}("");
        require(succ, "external call");
    }
}

