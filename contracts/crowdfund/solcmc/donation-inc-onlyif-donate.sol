// if `donation[A]` is increased after a transaction (of the Crowdfund contract),
// then that transaction must be a `donate` where A is the sender.

/// @custom:ghost
address addr_;
bool addrAssigned_;
bool inc;

/// @custom:preghost function donate
bool addrWasAssigned = addrAssigned_;
address a = addr_;
uint donbefore = donation[a];

/// @custom:postghost function donate
inc = ((donation[a] > donbefore) && (a != msg.sender) && (addrWasAssigned));

/// @custom:preghost function withdraw
bool addrWasAssigned = addrAssigned_;
address a = addr_;
uint donbefore = donation[a];

/// @custom:postghost function withdraw
inc = (donation[a] > donbefore && addrWasAssigned);

/// @custom:preghost function reclaim
bool addrWasAssigned = addrAssigned_;
address a = addr_;
uint donbefore = donation[a];

/// @custom:postghost function reclaim
inc = (donation[a] > donbefore && addrWasAssigned);

/// @custom:invariant
function invariant(address a) public {
    addr_ = a;
    if(!addrAssigned_) inc=false;
    addrAssigned_ = true;
    assert(!inc);
    inc = false;
}
