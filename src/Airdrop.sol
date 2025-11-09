// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Ownable} from "../lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import {SafeERC20} from "../lib/openzeppelin-contracts/contracts/token/ERC20/utils/SafeERC20.sol";
import {IERC20} from "../lib/openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";

contract Airdrop is Ownable {
    using SafeERC20 for IERC20;

    bool public isAirdropStarted = false;
    IERC20 public token;

    error AirdropStarted();
    error AirdropZeroValue();
    error AirdropHasNotStarted();
    error AirdropNoDoublePending();
    error AirdropInsufficientBalance();
    error AirdropNotWhitelisted();

    mapping(address => uint256) public valuesPerAddress;
    mapping(address => bool) public haveYouClaimed;

    event AirdropInitiated(address indexed owner, uint256 totalAmount);
    event WhitelistAdded(address[] addresses, uint256[] amounts);
    event TokensClaimed(address indexed claimer, uint256 amount);
    event AirdropExecuted(address[] recipients, uint256[] amounts);

    constructor(address tokenAddr) Ownable(msg.sender) {
        token = IERC20(tokenAddr);
    }

    // Start the airdrop
    function startAirdrop() external onlyOwner {
        if (isAirdropStarted) revert AirdropStarted();
        isAirdropStarted = true;
        emit AirdropInitiated(msg.sender, token.balanceOf(address(this)));
    }

    // Add addresses to whitelist with their allocation amounts
    function addToWhitelist(address[] calldata addresses, uint256[] calldata amounts) 
        external 
        onlyOwner 
    {
        require(addresses.length == amounts.length, "Length mismatch");
        require(addresses.length > 0, "Empty arrays");

        for (uint256 i = 0; i < addresses.length; i++) {
            require(addresses[i] != address(0), "Invalid address");
            require(amounts[i] > 0, "Amount must be > 0");
            
            if (valuesPerAddress[addresses[i]] > 0) revert AirdropNoDoublePending();
            
            valuesPerAddress[addresses[i]] = amounts[i];
        }

        emit WhitelistAdded(addresses, amounts);
    }

    // Users claim their airdrop tokens
    function claimAirdrop() external {
    if (!isAirdropStarted) revert AirdropHasNotStarted();
    if (haveYouClaimed[msg.sender]) revert AirdropNoDoublePending();  // Move this line up
    
    uint256 amount = valuesPerAddress[msg.sender];
    if (amount == 0) revert AirdropNotWhitelisted();

    haveYouClaimed[msg.sender] = true;
    valuesPerAddress[msg.sender] = 0;

    token.safeTransfer(msg.sender, amount);
    emit TokensClaimed(msg.sender, amount);
}

    // Owner can execute batch airdrop directly (alternative to whitelist + claim)
    function executeAirdrop(address[] calldata recipients, uint256[] calldata amounts) 
        external 
        onlyOwner 
    {
        require(recipients.length == amounts.length, "Length mismatch");
        require(recipients.length > 0, "No recipients");

        for (uint256 i = 0; i < recipients.length; i++) {
            require(recipients[i] != address(0), "Invalid address");
            require(amounts[i] > 0, "Amount must be > 0");
            
            token.safeTransfer(recipients[i], amounts[i]);
        }

        emit AirdropExecuted(recipients, amounts);
    }

    // Check claimable amount for an address
    function getClaimableAmount(address user) external view returns (uint256) {
        if (haveYouClaimed[user]) return 0;
        return valuesPerAddress[user];
    }

    // Owner can withdraw unclaimed tokens
    function withdrawTokens(uint256 amount) external onlyOwner {
        if (amount > token.balanceOf(address(this))) revert AirdropInsufficientBalance();
        token.safeTransfer(msg.sender, amount);
    }
}