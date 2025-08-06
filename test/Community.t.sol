// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";
import {Community} from "../src/Community.sol";

contract CommunityTest is Test {
    Token public token;
    Community public community;

    address public owner = makeAddr("owner");
    address public seller = makeAddr("seller");
    address public buyer = makeAddr("buyer");

    function setUp() public {
        vm.prank(owner);
        token = new Token();

        vm.prank(owner);
        community = new Community(address(token));

        // Setup initial balances
        vm.prank(owner);
        token.create(buyer, 1000 ether);
    }

    function test_CreateSaleAndTransfer() public {
        // 1. Seller creates a sale
        vm.prank(seller);
        community.createsale("My Item", 100 ether, 5);

        // 2. Buyer approves the community contract to spend their tokens
        vm.prank(buyer);
        token.approve(address(community), 200 ether);

        // 3. Buyer purchases 2 units
        uint256 sellerBalanceBefore = token.balanceOf(seller);
        uint256 buyerBalanceBefore = token.balanceOf(buyer);

        vm.prank(buyer);
        community.transfersale(0, 2);

        uint256 sellerBalanceAfter = token.balanceOf(seller);
        uint256 buyerBalanceAfter = token.balanceOf(buyer);

        assertEq(sellerBalanceAfter, sellerBalanceBefore + 200 ether, "Seller should receive funds");
        assertEq(buyerBalanceAfter, buyerBalanceBefore - 200 ether, "Buyer should spend funds");

        (,,,, bool active) = community.sales(0);
        assertTrue(active, "Sale should still be active");
    }
}
