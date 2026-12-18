# Delegatecall in Solidity

This project demonstrates how one smart contract executes another contract's code using `delegatecall()` while retaining its own storage and execution context.

### Contracts

- **ContractA:** Executes ContractB's function using `delegatecall()`.
- **ContractB:** Provides the logic for updating state variables.

Both contracts have matching storage layouts.

### Testing in Remix

1. Compile and deploy both contracts.
2. Copy ContractB's deployed address.
3. Execute `useDelegateCall()` on ContractA with ContractB's address and the number `50`.
4. Inspect the state variables of both contracts.

### Expected Results

| Variable | ContractA | ContractB |
|---|---|---|
| number | 50 | 0 |
| sender | Wallet address | Zero address |
| contractAddress | ContractA's address | Zero address |

### Conclusion

The `delegatecall()` function executes ContractB's code using ContractA's storage while preserving the original caller as `msg.sender`.

This is an educational example. In production, delegate calls should only target trusted contracts.
