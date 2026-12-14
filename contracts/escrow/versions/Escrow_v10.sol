// SPDX-License-Identifier: GPL-3.0-only
pragma solidity >= 0.8.2;

/// @custom:version conformant to specification, but every time ETH is sent, two calls are used instead of one.

contract Escrow {
   enum State {AGREE, DISPUTE, ARBITRATED, REDEEM, END}

    State state;

    address immutable buyer;
    address immutable seller;
    address immutable arbiter;
    uint immutable fee;
 
    modifier instate(State expected_state){         
        require(state == expected_state, "state");
        _;
    }
 
    uint deposit;       // buyer's deposit
    address recipient;  // recipient agreed or chosen by the arbiter

    constructor (address seller_, address arbiter_, uint fee_) payable {
        require(seller_ != address(0) && arbiter_ != address(0), "address(0)");
        require(fee_ < msg.value, "fee");    // The fee cannot be more than the deposit

        deposit = msg.value;
        buyer = msg.sender;
        seller = seller_;
        arbiter = arbiter_;
        fee = fee_;
        state = State.AGREE;
    }

    function approve_payment() instate(State.AGREE) public {
        require(msg.sender == buyer, "sender");
        state = State.REDEEM;
        recipient = seller;      
    }

    function refund() instate(State.AGREE) public {
        require(msg.sender == seller, "sender");
        state = State.REDEEM;
        recipient = buyer;
    }

    function open_dispute() instate(State.AGREE) public {
        require(msg.sender == buyer || msg.sender == seller, "sender");
        state = State.DISPUTE;
    }

    function arbitrate(address dst) instate(State.DISPUTE) public {
        require(msg.sender == arbiter, "sender");
        require(dst == buyer || dst == seller, "dst");
    
        recipient = dst;
        state = State.REDEEM;
        deposit -= fee;

        (bool success1,) = arbiter.call{value: fee/2}("");
        (bool success2,) = arbiter.call{value: fee - fee/2}("");
        require(success1 && success2);
    }

    function redeem() instate(State.REDEEM) public {
        state = State.END;
        (bool success1,) = recipient.call{value: deposit/2}("");
        (bool success2,) = recipient.call{value: deposit - deposit/2}("");
        require(success1 && success2);
    }
}
