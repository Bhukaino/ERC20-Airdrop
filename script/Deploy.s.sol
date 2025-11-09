// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Script, console} from "forge-std/Script.sol";
import {TechcrushERC20} from "src/TechCrushERC20.sol";
import {Airdrop} from "src/Airdrop.sol";

contract DeployScript is Script {
    function run() external returns (TechcrushERC20, Airdrop) {
        vm.startBroadcast();
        
        // Deploy token
        TechcrushERC20 token = new TechcrushERC20("TechCrush", "TCH");
        console.log("Token deployed at:", address(token));
        console.log("Total supply:", token.totalSupply());
        
        // Deploy airdrop contract
        Airdrop airdrop = new Airdrop(address(token));
        console.log("Airdrop deployed at:", address(airdrop));
        
        // Transfer tokens to airdrop contract (50% of supply for airdrops)
        uint256 airdropAllocation = token.totalSupply() / 2;
        token.transfer(address(airdrop), airdropAllocation);
        console.log("Transferred to airdrop contract:", airdropAllocation);
        
        vm.stopBroadcast();
        
        return (token, airdrop);
    }
}