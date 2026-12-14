// the contract balance does not increase after
// the end of the donation phase.

// Will fail to consider the contract receiving funds because of a `selfdestruct` or a coinbase transaction.

rule no_receive_after_deadline {
    env e;
    calldataarg args;
    method f;

    mathint bal_contract_prev = nativeBalances[currentContract];

    // Make sure it's a valid value
    require e.block.number <= 2^256-1;

    require e.block.number > currentContract.end_donate ;

    f(e, args);

    mathint bal_contract_next = nativeBalances[currentContract];

    assert bal_contract_next <= bal_contract_prev;
}