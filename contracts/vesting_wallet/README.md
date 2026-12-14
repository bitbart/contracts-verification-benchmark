# Vesting Wallet

## Specification
The contract handles the maturation (vesting) of native cryptocurrency for a given beneficiary. The constructor specifies the address of the beneficiary, the first block height (start) where the beneficiary can withdraw funds, and the overall duration of the vesting scheme. Once the scheme is expired, the beneficiary can withdraw all the funds from the contract. At any moment between the start and the expiration of the vesting scheme, the beneficiary can withdraw an amount of ETH proportional to the time passed since the start of the scheme. The contract can receive ETH at any time through external transactions: these funds will follow the vesting schedule as if they were deposited from the beginning.

## Properties
- **benef-only-recv**: only the beneficiary can receive ETH from the contract
- **exp-all-rel**: if the vesting scheme has expired, then exactly the whole contract balance is releasable.
- **ext-release-rel**: if the beneficiary is an externally owned account, after a successful call to `release`, the beneficiary receives `releasable()` ETH
- **no-start-no-rel**: if the vesting scheme has not started yet, then no balance is releasable.
- **rel-grows-linear**: releasable grows linearly between the start of the vesting scheme and its expiration: two successful consequent calls to `releasable` differ by c*t, where t is the timestamp difference between the two calls, and c is a fixed constant for the contract
- **rel-le-bal**: the amount of releasable ETH is always less than or equal to the contract balance.
- **rel-strict-incr**: before the expiration of the scheme and after the start of the vesting scheme, the releasable amount is strictly increasing whenever the contract balance and the released amount is constant.
- **release-rel**: after a successful call to `release`, the beneficiary receives `releasable()` ETH

## Versions
- **v1**: from [OpenZeppelin](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/finance/VestingWallet.sol).
- **v2**: releasable funds is over-approximated.
- **v3**: balance is releasable even if the vesting scheme hasn't started yet.
- **v4**: after a successful call to `release`, the beneficiary receives half of `releasable()` ETH.
- **v5**: any caller to `release` can receive ETH from the contract.
- **v6**: releasable grows quadratically.
- **v7**: before the expiration of the scheme and after the start of the vesting scheme, the releasable amount goes from the total allocation to 0, instead of growing from 0 to the total allocation.
- **v8**: all methods revert.
- **v9**: `releasable` is linear for some values and flat for others.
- **v10**: like v1, but ETH is sent using multiple calls.
- **v11**: releasable grows linearly at 1 ETH/s.
- **v12**: conforming to specification, but `released` is updated after ETH is sent.

## Verification data

- [Ground truth](ground-truth.csv)
- [Solcmc/z3](solcmc-z3.csv)
- [Solcmc/Eldarica](solcmc-eld.csv)
- [Certora](certora.csv)

## Experiments
### SolCMC
#### Z3
|         | benef-only-recv  | exp-all-rel      | ext-release-rel  | no-start-no-rel  | rel-grows-linear | rel-le-bal       | rel-strict-incr  | release-rel      |
|---------|------------------|------------------|------------------|------------------|------------------|------------------|------------------|------------------|
| **v1** | UNK              | UNK              | UNK              | UNK              | UNK              | FN               | TN               | UNK              |
| **v10** | UNK              | UNK              | UNK              | TP!              | UNK              | FN               | UNK              | UNK              |
| **v11** | UNK              | UNK              | UNK              | TP!              | UNK              | UNK              | FP!              | UNK              |
| **v12** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v2** | UNK              | FN               | UNK              | TP!              | UNK              | TN               | UNK              | UNK              |
| **v3** | UNK              | UNK              | UNK              | UNK              | UNK              | FN               | UNK              | UNK              |
| **v4** | UNK              | UNK              | UNK              | UNK              | UNK              | FN               | UNK              | UNK              |
| **v5** | UNK              | UNK              | UNK              | TP!              | UNK              | FN               | UNK              | UNK              |
| **v6** | UNK              | UNK              | UNK              | TP!              | UNK              | FN               | UNK              | UNK              |
| **v7** | UNK              | UNK              | UNK              | TP!              | UNK              | TP!              | UNK              | UNK              |
| **v8** | TP!              | FP!              | TP!              | TP!              | TP!              | TP!              | FP!              | TP!              |
| **v9** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
 

#### Eldarica
|         | benef-only-recv  | exp-all-rel      | ext-release-rel  | no-start-no-rel  | rel-grows-linear | rel-le-bal       | rel-strict-incr  | release-rel      |
|---------|------------------|------------------|------------------|------------------|------------------|------------------|------------------|------------------|
| **v1** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v10** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v11** | FN!              | FN!              | FN!              | TP!              | UNK              | TN!              | FP!              | FN!              |
| **v12** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v2** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v3** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v4** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v5** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v6** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v7** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
| **v8** | TP!              | FP!              | TP!              | TP!              | TP!              | TP!              | FP!              | TP!              |
| **v9** | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              | UNK              |
 

### Certora
|         | benef-only-recv  | exp-all-rel      | ext-release-rel  | no-start-no-rel  | rel-grows-linear | rel-le-bal       | rel-strict-incr  | release-rel      |
|---------|------------------|------------------|------------------|------------------|------------------|------------------|------------------|------------------|
| **v1** | TP!              | TP!              | TP!              | TP!              | TN               | TP!              | TN               | TP!              |
| **v10** | TP!              | TP!              | FN               | TP!              | TN               | TP!              | TN               | FN               |
| **v11** | TP!              | TP!              | TP!              | TP!              | FP!              | TN               | FP!              | TP!              |
| **v12** | TP!              | TP!              | TP!              | TP!              | TN               | TP!              | TN               | TP!              |
| **v2** | TP!              | FN               | TP!              | TP!              | TN               | TN               | TN               | TP!              |
| **v3** | TP!              | TP!              | TP!              | TN               | TN               | TP!              | TN               | TP!              |
| **v4** | TP!              | TP!              | TN               | TP!              | TN               | TP!              | TN               | TN               |
| **v5** | ERR              | TP!              | ERR              | TP!              | TN               | TP!              | TN               | ERR              |
| **v6** | TP!              | TP!              | TP!              | TP!              | TN               | TP!              | TN               | TP!              |
| **v7** | TP!              | TP!              | TP!              | TP!              | TN               | TP!              | TN               | TP!              |
| **v8** | TP!              | FP!              | TP!              | TP!              | ERR              | TP!              | ERR              | TP!              |
| **v9** | TP!              | TP!              | TP!              | TP!              | TN               | TP!              | TN               | TP!              |
 

