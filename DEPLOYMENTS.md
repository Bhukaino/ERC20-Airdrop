# Deployed Contract Addresses

## Anvil Local Testnet

### Network Details
- **Network Name**: Anvil Local
- **RPC URL**: http://127.0.0.1:8545
- **Chain ID**: 31337
- **Block Explorer**: N/A (Local testnet)
- **Deployment Date**: November 9, 2025

### Contract Addresses

#### TechCrushERC20 Token
- **Address**: `0x5FbDB2315678afecb367f032d93F642f64180aa3`
- **Token Name**: TechCrush
- **Symbol**: TCH
- **Decimals**: 18
- **Total Supply**: 1,000,000 TCH
- **Deployer**: 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266

#### Airdrop Contract
- **Address**: `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512`
- **Token Address**: 0x5FbDB2315678afecb367f032d93F642f64180aa3
- **Initial Allocation**: 500,000 TCH
- **Owner**: 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266

## Airdrop Execution Details

### Distribution Summary
- **Total Recipients**: 15 addresses
- **Amount per Recipient**: 1,000 TCH
- **Total Distributed**: 15,000 TCH
- **Distribution Method**: Direct batch transfer (executeAirdrop)
- **Transaction Hash**: Available in Anvil terminal logs

### Recipient Addresses

| # | Address |                                      |Amount | Status |
|---|---------------------------------------|--------|-------|
| 1 | 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 | 1,000 TCH | Completed |
| 2 | 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 | 1,000 TCH | Completed |
| 3 | 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC | 1,000 TCH | Completed |
| 4 | 0x90F79bf6EB2c4f870365E785982E1f101E93b906 | 1,000 TCH | Completed |
| 5 | 0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65 | 1,000 TCH | Completed |
| 6 | 0x9965507D1a55bcC2695C58ba16FB37d819B0A4dc | 1,000 TCH | Completed |
| 7 | 0x976EA74026E726554dB657fA54763abd0C3a0aa9 | 1,000 TCH | Completed |
| 8 | 0x14dC79964da2C08b23698B3D3cc7Ca32193d9955 | 1,000 TCH | Completed |
| 9 | 0x23618e81E3f5cdF7f54C3d65f7FBc0aBf5B21E8f | 1,000 TCH | Completed |
| 10 | 0xa0Ee7A142d267C1f36714E4a8F75612F20a79720 | 1,000 TCH | Completed |
| 11 | 0xBcd4042DE499D14e55001CcbB24a551F3b954096 | 1,000 TCH | Completed |
| 12 | 0x71bE63f3384f5fb98995898A86B02Fb2426c5788 | 1,000 TCH | Completed |
| 13 | 0xFABB0ac9d68B0B445fB7357272Ff202C5651694a | 1,000 TCH | Completed |
| 14 | 0x1CBd3b2770909D4e10f157cABC84C7264073C9Ec | 1,000 TCH | Completed |
| 15 | 0xdF3e18d64BC6A983f673Ab319CCaE4f1a57C7097 | 1,000 TCH | Completed |

## Verification Commands

### Check Token Balance
```bash
cast call 0x5FbDB2315678afecb367f032d93F642f64180aa3 "balanceOf(address)" <RECIPIENT_ADDRESS> --rpc-url http://127.0.0.1:8545
```

### Check Total Supply
```bash
cast call 0x5FbDB2315678afecb367f032d93F642f64180aa3 "totalSupply()" --rpc-url http://127.0.0.1:8545
```

### Check Token Name
```bash
cast call 0x5FbDB2315678afecb367f032d93F642f64180aa3 "name()" --rpc-url http://127.0.0.1:8545
```

### Check Airdrop Status
```bash
cast call 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512 "isAirdropStarted()" --rpc-url http://127.0.0.1:8545
```

## MetaMask Configuration

To view these tokens in MetaMask:

1. **Add Anvil Network**
   - Network Name: Anvil Local
   - RPC URL: http://127.0.0.1:8545
   - Chain ID: 31337
   - Currency Symbol: ETH

2. **Import Token**
   - Token Address: 0x5FbDB2315678afecb367f032d93F642f64180aa3
   - Token Symbol: TCH
   - Decimals: 18

3. **Import Account** (use any Anvil private key)
   - Example: 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80

## Notes

- These are local testnet deployments on Anvil
- Contracts are not deployed to public testnets (Sepolia, Goerli) or mainnet
- For production deployment, use appropriate testnet/mainnet RPC URLs
- Always verify contracts on Etherscan after mainnet deployment