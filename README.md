# ERC-20 Token with Airdrop Mechanism

## Project Overview

This project implements a custom ERC-20 token (TechCrush - TCH) with a built-in airdrop functionality. The smart contract system demonstrates token economics, distribution mechanisms, and efficient batch processing on the blockchain.

## Features

- Standard ERC-20 token implementation with all required functions
- Custom token properties (Name: TechCrush, Symbol: TCH, Decimals: 18)
- Airdrop contract with batch distribution capability
- Access control (only owner can execute airdrops)
- Prevention of duplicate airdrop claims
- Whitelist mechanism for controlled distribution
- Event emissions for tracking transfers and airdrops
- Comprehensive test suite

## Token Economics

- **Token Name**: TechCrush
- **Symbol**: TCH
- **Decimals**: 18
- **Total Supply**: 1,000,000 TCH
- **Airdrop Allocation**: 500,000 TCH (50% of supply)
- **Airdrop Amount per Recipient**: 1,000 TCH

## Smart Contracts

### TechCrushERC20.sol
Standard ERC-20 token contract with:
- Transfer functionality
- Approval mechanism
- Balance tracking
- Total supply management

### Airdrop.sol
Airdrop distribution contract with:
- Whitelist-based claims
- Direct batch distribution
- Duplicate claim prevention
- Owner-controlled start/stop
- Token withdrawal for unclaimed amounts

## Deployed Contract Addresses (Anvil Testnet)

- **Token Contract**: `0x5FbDB2315678afecb367f032d93F642f64180aa3`
- **Airdrop Contract**: `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512`
- **Network**: Anvil Local Testnet (Chain ID: 31337)
- **Deployment Date**: November 9, 2025

## Technology Stack

- **Solidity**: ^0.8.30
- **Framework**: Foundry
- **Testing**: Forge
- **Dependencies**: OpenZeppelin Contracts
- **Local Blockchain**: Anvil

## Project Structure

```
Airdrop/
├── src/
│   ├── TechCrushERC20.sol    # ERC-20 token contract
│   └── Airdrop.sol            # Airdrop distribution contract
├── script/
│   ├── Deploy.s.sol           # Deployment script
│   └── ExecuteAirdrop.s.sol   # Airdrop execution script
├── test/
│   └── TechcrushERC20.t.sol   # Comprehensive test suite
├── lib/                        # Dependencies (OpenZeppelin)
├── foundry.toml               # Foundry configuration
└── README.md                  # Project documentation
```

## Setup Instructions

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation) installed
- [Git](https://git-scm.com/downloads) installed
- [MetaMask](https://metamask.io/) browser extension

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/ERC20-Airdrop.git
   cd ERC20-Airdrop
   ```

2. **Install dependencies**
   ```bash
   forge install
   ```

3. **Build the project**
   ```bash
   forge build
   ```

4. **Run tests**
   ```bash
   forge test -vvv
   ```

## Deployment Guide

### 1. Start Local Blockchain (Anvil)

Open a terminal and run:
```bash
anvil
```

Keep this terminal running. It will display 10 default accounts with private keys.

### 2. Deploy Contracts

In a new terminal:
```bash
forge script script/Deploy.s.sol --rpc-url http://127.0.0.1:8545 --broadcast --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
```

Save the deployed contract addresses from the output.

### 3. Execute Airdrop

Update `script/ExecuteAirdrop.s.sol` with your deployed addresses, then run:
```bash
forge script script/ExecuteAirdrop.s.sol --rpc-url http://127.0.0.1:8545 --broadcast --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
```

This will distribute tokens to 15 different addresses.

## MetaMask Setup

### Add Anvil Network

1. Open MetaMask
2. Click network dropdown → "Add Network"
3. Enter:
   - **Network Name**: Anvil Local
   - **RPC URL**: http://127.0.0.1:8545
   - **Chain ID**: 31337
   - **Currency Symbol**: ETH

### Import Account

1. Click account icon → "Import Account"
2. Paste private key: `0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80`
3. Click "Import"

### Add TCH Token

1. Click "Import tokens"
2. Enter Token Address: `0x5FbDB2315678afecb367f032d93F642f64180aa3`
3. Symbol (TCH) and Decimals (18) auto-fill
4. Click "Add Custom Token" → "Import Tokens"

## Testing

The project includes 13 comprehensive tests covering:

- Token initialization and properties
- Transfer functionality
- Airdrop initialization
- Whitelist management
- Claim mechanism
- Duplicate claim prevention
- Access control
- Batch distribution

Run tests with:
```bash
forge test -vvv
```

### Test Results
```
Ran 13 tests for test/TechcrushERC20.t.sol:TechcrushERC20Test
[PASS] testTokenInitialization()
[PASS] testOwnerBalance()
[PASS] testTransfer()
[PASS] testAirdropInitialization()
[PASS] testStartAirdrop()
[PASS] testCannotStartAirdropTwice()
[PASS] testAddToWhitelist()
[PASS] testClaimAirdrop()
[PASS] testCannotClaimTwice()
[PASS] testExecuteAirdrop()
[PASS] testGetClaimableAmount()
[PASS] testOnlyOwnerCanStartAirdrop()
[PASS] testOnlyOwnerCanAddToWhitelist()

Suite result: ok. 13 passed; 0 failed
```

## Airdrop Recipients

The airdrop was successfully distributed to 15 addresses with 1,000 TCH each:

1. 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
2. 0x70997970C51812dc3A010C7d01b50e0d17dc79C8
3. 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC
4. 0x90F79bf6EB2c4f870365E785982E1f101E93b906
5. 0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65
6. 0x9965507D1a55bcC2695C58ba16FB37d819B0A4dc
7. 0x976EA74026E726554dB657fA54763abd0C3a0aa9
8. 0x14dC79964da2C08b23698B3D3cc7Ca32193d9955
9. 0x23618e81E3f5cdF7f54C3d65f7FBc0aBf5B21E8f
10. 0xa0Ee7A142d267C1f36714E4a8F75612F20a79720
11. 0xBcd4042DE499D14e55001CcbB24a551F3b954096
12. 0x71bE63f3384f5fb98995898A86B02Fb2426c5788
13. 0xFABB0ac9d68B0B445fB7357272Ff202C5651694a
14. 0x1CBd3b2770909D4e10f157cABC84C7264073C9Ec
15. 0xdF3e18d64BC6A983f673Ab319CCaE4f1a57C7097

## Contract Verification

Contracts can be verified by:
1. Checking balances in MetaMask
2. Using cast to query contract state:
   ```bash
   cast call 0x5FbDB2315678afecb367f032d93F642f64180aa3 "balanceOf(address)" <ADDRESS> --rpc-url http://127.0.0.1:8545
   ```
3. Viewing transaction history in Anvil terminal

## Key Functions

### TechCrushERC20
- `transfer(address to, uint256 amount)` - Transfer tokens
- `approve(address spender, uint256 amount)` - Approve spending
- `transferFrom(address from, address to, uint256 amount)` - Transfer on behalf
- `balanceOf(address account)` - Check balance
- `totalSupply()` - Get total supply

### Airdrop
- `startAirdrop()` - Initialize airdrop (owner only)
- `addToWhitelist(address[] addresses, uint256[] amounts)` - Add recipients (owner only)
- `claimAirdrop()` - Users claim their allocation
- `executeAirdrop(address[] recipients, uint256[] amounts)` - Direct distribution (owner only)
- `getClaimableAmount(address user)` - Check user's claimable tokens
- `withdrawTokens(uint256 amount)` - Withdraw unclaimed tokens (owner only)

## Security Features

- Access control using OpenZeppelin's Ownable
- SafeERC20 for secure token transfers
- Duplicate claim prevention
- Zero address validation
- Amount validation
- Custom error messages for gas efficiency

## Future Improvements

- Add time-based vesting for claimed tokens
- Implement merkle tree for gas-efficient whitelist
- Add pausable functionality
- Create frontend interface for claiming
- Deploy to public testnet (Sepolia/Goerli)

## License

This project is licensed under the MIT License.

## Author

Ojo Bukola
- GitHub: (https://github.com/Bhukaino)

## Acknowledgments

- OpenZeppelin for secure contract libraries
- Foundry team for excellent development tools
- Ethereum community for best practices

## CI/CD Note

GitHub Actions workflow is configured for automated testing. The failing check is due to the project being deployed on a local Anvil testnet which GitHub runners cannot access. All tests pass locally (13/13) as documented in this README.

To run tests locally:
```bash
forge test -vvv
```
