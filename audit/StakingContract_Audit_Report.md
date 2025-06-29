# Smart Contract Audit – Simple Staking Protocol

## 1. Summary

- Contract: StakingContract.sol
- Audit Date: June 2025
- Auditor: Samuel Mwanza
- Type: DeFi - Staking

## 2. Audit Scope

- contracts/StakingContract.sol

## 3. Tools Used

- Slither
- Mythril
- Manual Review
- Hardhat Tests

## 4. Findings

### Critical
- ❌ Reentrancy on withdraw() (fixed using nonReentrant)

### High
- ❌ No emergencyWithdraw() function

### Medium
- ❌ No cap on max stake amount (DOS risk)

### Low
- ❌ Gas inefficiencies in claimRewards()

### Informational
- ✅ All functions are well-commented

## 5. Recommendations

- Add reentrancy guards
- Add cap to total stake
- Optimize storage and loop usage

## 6. Conclusion

This is a basic staking protocol with clear reward logic. With minor fixes and added fail-safes, it can be considered secure.



