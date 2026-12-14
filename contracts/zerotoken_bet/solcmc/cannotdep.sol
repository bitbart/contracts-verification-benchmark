// if B has at less than 1 token or he has already joined the bet,
// then he cannot deposit 1 token in the contract

/// @custom:ghost
function checkBalanceType(uint b) pure internal returns(bool isSigned, uint unsigned, int signed) { return (false, b, 0); }
function checkBalanceType( int b) pure internal returns(bool isSigned, uint unsigned, int signed) { return ( true, 0, b); }

/// @custom:preghost function deposit
bool pre = balance_b<1;
(bool isSigned, uint old_balance_b_uint, int old_balance_b_int) = checkBalanceType(balance_b);

/// @custom:postghost function deposit
assert (
        !pre
    ||  ( isSigned || (uint(balance_b) == old_balance_b_uint))
    &&  (!isSigned || ( int(balance_b) == old_balance_b_int ))
    );
// If the requirements for deposit weren't satisfied, then balance_b must not have changed
