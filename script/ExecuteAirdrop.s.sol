// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Script, console} from "forge-std/Script.sol";
import {TechcrushERC20} from "src/TechCrushERC20.sol";
import {Airdrop} from "src/Airdrop.sol";

contract ExecuteAirdropScript is Script {
    // Replace these with your actual deployed contract addresses
    address constant TOKEN_ADDRESS = 0x5FbDB2315678afecb367f032d93F642f64180aa3;
    address constant AIRDROP_ADDRESS = 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512;
    
    function run() external {
        TechcrushERC20 token = TechcrushERC20(TOKEN_ADDRESS);
        Airdrop airdrop = Airdrop(AIRDROP_ADDRESS);
        
        // Create array of 15 recipient addresses (you can use Anvil's default accounts)
        address[] memory recipients = new address[](15);
        recipients[0] = 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266;
        recipients[1] = 0x70997970C51812dc3A010C7d01b50e0d17dc79C8;
        recipients[2] = 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC;
        recipients[3] = 0x90F79bf6EB2c4f870365E785982E1f101E93b906;
        recipients[4] = 0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65;
        recipients[5] = 0x9965507D1a55bcC2695C58ba16FB37d819B0A4dc;
        recipients[6] = 0x976EA74026E726554dB657fA54763abd0C3a0aa9;
        recipients[7] = 0x14dC79964da2C08b23698B3D3cc7Ca32193d9955;
        recipients[8] = 0x23618e81E3f5cdF7f54C3d65f7FBc0aBf5B21E8f;
        recipients[9] = 0xa0Ee7A142d267C1f36714E4a8F75612F20a79720;
        recipients[10] = 0xBcd4042DE499D14e55001CcbB24a551F3b954096;
        recipients[11] = 0x71bE63f3384f5fb98995898A86B02Fb2426c5788;
        recipients[12] = 0xFABB0ac9d68B0B445fB7357272Ff202C5651694a;
        recipients[13] = 0x1CBd3b2770909D4e10f157cABC84C7264073C9Ec;
        recipients[14] = 0xdF3e18d64BC6A983f673Ab319CCaE4f1a57C7097;
        
        // Define amounts for each recipient (1000 tokens each)
        uint256[] memory amounts = new uint256[](15);
        for (uint256 i = 0; i < 15; i++) {
            amounts[i] = 1000 * 10**18; // 1000 tokens with 18 decimals
        }
        
        vm.startBroadcast();
        
        // Method 1: Using executeAirdrop (direct transfer)
        console.log("Executing airdrop to 15 addresses...");
        airdrop.executeAirdrop(recipients, amounts);
        console.log("Airdrop completed!");
        
        // Verify balances
        for (uint256 i = 0; i < recipients.length; i++) {
            uint256 balance = token.balanceOf(recipients[i]);
            console.log("Recipient", i, "balance:", balance);
        }
        
        vm.stopBroadcast();
    }
    
    // Alternative: Using whitelist + claim method
    function runWithWhitelist() external {
        TechcrushERC20 token = TechcrushERC20(TOKEN_ADDRESS);
        Airdrop airdrop = Airdrop(AIRDROP_ADDRESS);
        
        address[] memory recipients = new address[](15);
        // Same recipients as above...
        recipients[0] = 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266;
        // ... (add all 15)
        
        uint256[] memory amounts = new uint256[](15);
        for (uint256 i = 0; i < 15; i++) {
            amounts[i] = 1000 * 10**18;
        }
        
        vm.startBroadcast();
        
        // Add to whitelist
        console.log("Adding addresses to whitelist...");
        airdrop.addToWhitelist(recipients, amounts);
        
        // Start airdrop
        console.log("Starting airdrop...");
        airdrop.startAirdrop();
        
        console.log("Whitelist setup complete. Users can now claim!");
        
        vm.stopBroadcast();
    }
}