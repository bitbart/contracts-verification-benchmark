// before the deadline, if B has at least 1 token and he has not joined the bet yet, 
// then he can deposit 1 token in the contract

/// @custom:run certoraRun versions/ZeroTokenBet_v1.sol:ZeroTokenBet --verify ZeroTokenBet:certora/candep.spec

rule candep_1 {

    env e;
    mathint old_balance_b = currentContract.balance_b;
    mathint old_balance = currentContract.balance;

    require e.block.number <= currentContract.timeout_block;
    require old_balance_b>=1 && old_balance==1;

    //deposit(e);
    deposit@withrevert(e);

    bool depositReverted = lastReverted;

    mathint new_balance_b = currentContract.balance_b;
    mathint new_balance = currentContract.balance;

    assert !depositReverted => (new_balance_b==old_balance_b-1 && new_balance==2);

}

// Would otherwise yield false positive if `deposit` always reverts
// Because (false => *) is true
rule candep_2 {
    env e;
    deposit@withrevert(e);
    satisfy !lastReverted;
}