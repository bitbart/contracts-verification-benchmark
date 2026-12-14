/// @custom:ghost
uint cBalBefore;
uint cBalAfter;
uint oBalBefore;
uint oBalAfter;

/// @custom:preghost function withdraw
cBalBefore = address(this).balance;
oBalBefore = owner.balance;

/// @custom:postghost function withdraw
cBalAfter = address(this).balance;
oBalAfter = owner.balance;
assert(cBalAfter == 0);
assert(oBalAfter > oBalBefore);
assert(oBalAfter - oBalBefore == cBalBefore);
