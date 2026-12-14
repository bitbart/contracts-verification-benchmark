// after a non-reverting `reclaim` by `msg.sender` A,
// the ETH balance of A is increased by an amount equal to `donation[A]`
// before `reclaim` was called.

// Fails to take into account cases where the sender redirects the funds to another address upon receiving them, yielding false positives.
// The test will still fail if the contract sends the wrong amount in a non-reverting call.

rule reclaim_own_funds {
    env e;
    
    require(e.block.number > currentContract.end_donate);
    require(nativeBalances[currentContract] < currentContract.goal);
    require(currentContract.donation[e.msg.sender] > 0);
    require(e.msg.value == 0);

    // trivial check to rule out unrealistic scenarios
    require(e.msg.sender != currentContract);

    mathint bal_A_prev = nativeBalances[e.msg.sender];
    mathint donation_A = currentContract.donation[e.msg.sender];
    
    reclaim(e);   

    mathint bal_A_next = nativeBalances[e.msg.sender];
 
    assert bal_A_next == bal_A_prev + donation_A;
}
