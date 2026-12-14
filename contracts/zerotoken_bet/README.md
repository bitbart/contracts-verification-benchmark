# Zero Token Bet

## Specification
The contract involves two players, each owning 1 token, and an oracle. Player A initiates the contract by depositing its token. Then, player B can deposit its token. Once both players have deposited their token, the oracle chooses the winner, which receives the 2 tokens. After a given time limit, it is only possibile for both players to take their tokens back, if any. In this contract, tokens are stored in contract fields.

## Properties
- **ab-gte0**: the balance of player A is always nonnegative.
- **ab-lte2**: the balance of player A does not exceed 2 tokens.
- **bb-gte0**: the balance of player B is always nonnegative.
- **bb-lte2**: the balance of player B does not exceed 2 tokens.
- **candep**: before the deadline, if B has at least 1 token and he has not joined the bet yet, then he can deposit 1 token in the contract.
- **cannotdep**: if B has less than 1 token or he has already joined the bet, then he cannot deposit 1 token in the contract.
- **cb-gte0**: the contract balance is always nonnegative.
- **cb-lte2**: the contract balance does not exceed 2 tokens.

## Versions
- **v1**: compliant with the specification.
- **v2**: `deposit()` omits require enforcing a single call.
- **v3**: the balance of player A can be negative, as player A can deposit.
- **v4**: B cannot deposit.
- **v5**: the contract balance can be negative, as `win()` sends the whole balance to both A and B.
- **v6**: all methods always revert.
- **v7**: all methods but `deposit` always revert.
- **v8**: all methods do nothing.
- **v9**: all methods but `deposit` do nothing.
- **v10**: simplest way to comply with no property.
- **v11**: `timeout_block = type(uint256).max` and no `require (block.number > timeout_block)` check in `win`.
- **v12**: compliant with the specification, with all methods explicitly enforcing a total of 2 tokens.
- **v13**: compliant with the specification, with all methods explicitly enforcing a total of 2 tokens and balances are stored as `uint`.

## Verification data

- [Ground truth](ground-truth.csv)
- [Solcmc/z3](solcmc-z3.csv)
- [Solcmc/Eldarica](solcmc-eld.csv)
- [Certora](certora.csv)

## Experiments
### SolCMC
#### Z3
|         | ab-gte0   | ab-lte2   | bb-gte0   | bb-lte2   | candep    | cannotdep | cb-gte0   | cb-lte2   |
|---------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|
| **v1** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v10** | TN!       | TN!       | TN!       | TN!       | TN!       | TN!       | TN!       | TN!       |
| **v11** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v12** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v13** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v2** | TP!       | TN!       | TN!       | UNK       | TP!       | TN!       | TP!       | TN!       |
| **v3** | TN!       | TP!       | TP!       | TN!       | TN!       | TP!       | TP!       | TP!       |
| **v4** | TP!       | TP!       | TP!       | TP!       | TN!       | TP!       | TP!       | TP!       |
| **v5** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TN!       | TP!       |
| **v6** | TP!       | TP!       | TP!       | TP!       | FP!       | TP!       | TP!       | TP!       |
| **v7** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v8** | TP!       | TP!       | TP!       | TP!       | TN!       | TP!       | TP!       | TP!       |
| **v9** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
 

#### Eldarica
|         | ab-gte0   | ab-lte2   | bb-gte0   | bb-lte2   | candep    | cannotdep | cb-gte0   | cb-lte2   |
|---------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|
| **v1** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v10** | TN!       | TN!       | TN!       | TN!       | TN!       | TN!       | TN!       | TN!       |
| **v11** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v12** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v13** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v2** | TP!       | TN!       | TN!       | TP!       | TP!       | TN!       | TP!       | TN!       |
| **v3** | TN!       | TP!       | TP!       | TN!       | TN!       | TP!       | TP!       | TP!       |
| **v4** | TP!       | TP!       | TP!       | TP!       | TN!       | TP!       | TP!       | TP!       |
| **v5** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TN!       | TP!       |
| **v6** | TP!       | TP!       | TP!       | TP!       | FP!       | TP!       | TP!       | TP!       |
| **v7** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v8** | TP!       | TP!       | TP!       | TP!       | TN!       | TP!       | TP!       | TP!       |
| **v9** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
 

### Certora
|         | ab-gte0   | ab-lte2   | bb-gte0   | bb-lte2   | candep    | cannotdep | cb-gte0   | cb-lte2   |
|---------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|
| **v1** | TP!       | FN        | TP!       | FN        | TP!       | TP!       | TP!       | FN        |
| **v10** | TN        | TN        | TN        | TN        | TN        | TN        | TN        | TN        |
| **v11** | TP!       | FN        | TP!       | FN        | TP!       | TP!       | TP!       | FN        |
| **v12** | TP!       | FN        | TP!       | FN        | TP!       | TP!       | TP!       | FN        |
| **v13** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       |
| **v2** | TP!       | TN        | TN        | FN        | TP!       | TN        | TP!       | TN        |
| **v3** | TN        | FN        | TP!       | TN        | TN        | TP!       | TP!       | TP!       |
| **v4** | TP!       | FN        | TP!       | FN        | TN        | TP!       | TP!       | TP!       |
| **v5** | TP!       | FN        | TP!       | FN        | TP!       | TP!       | TN        | FN        |
| **v6** | TP!       | TP!       | TP!       | TP!       | TN        | TP!       | TP!       | TP!       |
| **v7** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | FN        |
| **v8** | TP!       | TP!       | TP!       | TP!       | TN        | TP!       | TP!       | TP!       |
| **v9** | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | TP!       | FN        |
 

