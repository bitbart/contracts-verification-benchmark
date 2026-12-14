// wd-transfer-to-owner:
// after a non-reverting `withdraw`, the ETH balance of owner is increased by an amount
// equal to the balance (of Crowdfund) before `withdraw` was called.

function invariant(/*/ address payable user_ /* v6 */) public {
    uint contractOldBalance = address(this).balance;
    uint ownerOldBalance = owner.balance;
    withdraw(/*/ user_ /* v6 */);
    uint ownerNewBalance = owner.balance;
    assert(ownerNewBalance - ownerOldBalance == contractOldBalance);
}