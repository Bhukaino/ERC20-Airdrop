// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import { ERC20 } from "../lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

contract TechcrushERC20 is ERC20 {
    
    uint256 public constant TOTAL_SUPPLY = 1_000_000 * 10 ** 18;

    constructor(
        string memory _name,
        string memory _symbol
    ) ERC20(_name, _symbol) {
        // Mint all tokens to the deployer
        _mint(msg.sender, TOTAL_SUPPLY);
    }

    // Function to transfer tokens to airdrop contract
    function setupAirdrop(address airdropContract, uint256 amount) external {
        require(airdropContract != address(0), "Invalid airdrop address");
        _transfer(msg.sender, airdropContract, amount);
    }
}