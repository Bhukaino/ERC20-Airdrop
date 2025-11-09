// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Test, console} from "forge-std/Test.sol";
import {TechcrushERC20} from "src/TechCrushERC20.sol";
import {Airdrop} from "src/Airdrop.sol";

contract TechcrushERC20Test is Test {
    TechcrushERC20 public token;
    Airdrop public airdrop;
    
    address public owner = makeAddr("owner");
    address public user1 = makeAddr("user1");
    address public user2 = makeAddr("user2");
    address public user3 = makeAddr("user3");
    
    uint256 constant INITIAL_SUPPLY = 1_000_000 * 10**18;
    uint256 constant AIRDROP_AMOUNT = 1000 * 10**18;

    function setUp() public {
        vm.startPrank(owner);
        token = new TechcrushERC20("TechCrush", "TCH");
        airdrop = new Airdrop(address(token));
        
        // Transfer tokens to airdrop contract
        token.transfer(address(airdrop), 100_000 * 10**18);
        vm.stopPrank();
    }

    // ============ Token Tests ============
    
    function testTokenInitialization() public view {
        assertEq(token.name(), "TechCrush");
        assertEq(token.symbol(), "TCH");
        assertEq(token.decimals(), 18);
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
    }

    function testOwnerBalance() public view {
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - 100_000 * 10**18);
    }

    function testTransfer() public {
        vm.prank(owner);
        token.transfer(user1, 1000 * 10**18);
        assertEq(token.balanceOf(user1), 1000 * 10**18);
    }

    // ============ Airdrop Tests ============
    
    function testAirdropInitialization() public view {
        assertEq(address(airdrop.token()), address(token));
        assertEq(airdrop.owner(), owner);
        assertEq(airdrop.isAirdropStarted(), false);
    }

    function testStartAirdrop() public {
        vm.prank(owner);
        airdrop.startAirdrop();
        assertTrue(airdrop.isAirdropStarted());
    }

    function testCannotStartAirdropTwice() public {
        vm.startPrank(owner);
        airdrop.startAirdrop();
        
        vm.expectRevert(Airdrop.AirdropStarted.selector);
        airdrop.startAirdrop();
        vm.stopPrank();
    }

    function testAddToWhitelist() public {
        address[] memory recipients = new address[](3);
        recipients[0] = user1;
        recipients[1] = user2;
        recipients[2] = user3;
        
        uint256[] memory amounts = new uint256[](3);
        amounts[0] = AIRDROP_AMOUNT;
        amounts[1] = AIRDROP_AMOUNT;
        amounts[2] = AIRDROP_AMOUNT;
        
        vm.prank(owner);
        airdrop.addToWhitelist(recipients, amounts);
        
        assertEq(airdrop.valuesPerAddress(user1), AIRDROP_AMOUNT);
        assertEq(airdrop.valuesPerAddress(user2), AIRDROP_AMOUNT);
        assertEq(airdrop.valuesPerAddress(user3), AIRDROP_AMOUNT);
    }

    function testClaimAirdrop() public {
        // Setup whitelist
        address[] memory recipients = new address[](1);
        recipients[0] = user1;
        
        uint256[] memory amounts = new uint256[](1);
        amounts[0] = AIRDROP_AMOUNT;
        
        vm.startPrank(owner);
        airdrop.addToWhitelist(recipients, amounts);
        airdrop.startAirdrop();
        vm.stopPrank();
        
        // User claims
        vm.prank(user1);
        airdrop.claimAirdrop();
        
        assertEq(token.balanceOf(user1), AIRDROP_AMOUNT);
        assertTrue(airdrop.haveYouClaimed(user1));
    }

    function testCannotClaimTwice() public {
        // Setup
        address[] memory recipients = new address[](1);
        recipients[0] = user1;
        uint256[] memory amounts = new uint256[](1);
        amounts[0] = AIRDROP_AMOUNT;
        
        vm.startPrank(owner);
        airdrop.addToWhitelist(recipients, amounts);
        airdrop.startAirdrop();
        vm.stopPrank();
        
        // First claim
        vm.prank(user1);
        airdrop.claimAirdrop();
        
        // Second claim should fail
        vm.prank(user1);
        vm.expectRevert(Airdrop.AirdropNoDoublePending.selector);
        airdrop.claimAirdrop();
    }

    function testExecuteAirdrop() public {
        address[] memory recipients = new address[](3);
        recipients[0] = user1;
        recipients[1] = user2;
        recipients[2] = user3;
        
        uint256[] memory amounts = new uint256[](3);
        amounts[0] = AIRDROP_AMOUNT;
        amounts[1] = AIRDROP_AMOUNT * 2;
        amounts[2] = AIRDROP_AMOUNT * 3;
        
        vm.prank(owner);
        airdrop.executeAirdrop(recipients, amounts);
        
        assertEq(token.balanceOf(user1), AIRDROP_AMOUNT);
        assertEq(token.balanceOf(user2), AIRDROP_AMOUNT * 2);
        assertEq(token.balanceOf(user3), AIRDROP_AMOUNT * 3);
    }

    function testGetClaimableAmount() public {
        address[] memory recipients = new address[](1);
        recipients[0] = user1;
        uint256[] memory amounts = new uint256[](1);
        amounts[0] = AIRDROP_AMOUNT;
        
        vm.prank(owner);
        airdrop.addToWhitelist(recipients, amounts);
        
        assertEq(airdrop.getClaimableAmount(user1), AIRDROP_AMOUNT);
    }

    function testOnlyOwnerCanStartAirdrop() public {
        vm.prank(user1);
        vm.expectRevert();
        airdrop.startAirdrop();
    }

    function testOnlyOwnerCanAddToWhitelist() public {
        address[] memory recipients = new address[](1);
        recipients[0] = user1;
        uint256[] memory amounts = new uint256[](1);
        amounts[0] = AIRDROP_AMOUNT;
        
        vm.prank(user1);
        vm.expectRevert();
        airdrop.addToWhitelist(recipients, amounts);
    }
}