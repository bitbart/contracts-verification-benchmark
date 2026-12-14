// before the deadline, if B has at least 1 token and he has not joined the bet yet, 
// then he can deposit 1 token in the contract

/// @custom:ghost
function checkBalanceType(uint b) pure internal returns(bool isSigned, uint unsigned, int signed) { return (false, b, 0); }
function checkBalanceType( int b) pure internal returns(bool isSigned, uint unsigned, int signed) { return ( true, 0, b); }

/// @custom:preghost function deposit
bool pre = block.number <= timeout_block && balance_b>=1 && balance==1;
(bool isSigned, uint old_balance_b_uint, int old_balance_b_int) = checkBalanceType(balance_b);

/// @custom:postghost function deposit
assert (
        !pre
    ||  ( isSigned || (uint(balance_b) == old_balance_b_uint-1 && balance==2))
    &&  (!isSigned || ( int(balance_b) == old_balance_b_int -1 && balance==2))
    );
