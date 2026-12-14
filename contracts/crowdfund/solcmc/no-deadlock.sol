// at least one of the main functions (donate, withdraw, reclaim)
// must not revert if the contract has a balance and the caller has made a donation.

/// @custom:ghost
mapping(address => bool) hasDonated;

/// @custom:postghost function donate
hasDonated[msg.sender] = true;

/// @custom:postghost function reclaim
hasDonated[msg.sender] = false;

/// @custom:invariant
function invariant(/*/ address payable user_ /* v6 */) public {
    
    require(msg.sender.balance > 0);
    
    require(donation[msg.sender] > 0 || hasDonated[msg.sender]);

    bool donateSuccess;
    bool withdrawSuccess;
    bool reclaimSuccess;

    try this.donate{value: 0}() {
        donateSuccess = true;
    } catch {
        donateSuccess = false;
    }

    try this.withdraw() {
        withdrawSuccess = true;
    } catch {
        withdrawSuccess = false;
    }

    try this.reclaim() {
        reclaimSuccess = true;
    } catch {
        reclaimSuccess = false;
    }

    assert(donateSuccess || withdrawSuccess || reclaimSuccess);
}
