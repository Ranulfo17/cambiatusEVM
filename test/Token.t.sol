// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";


contract TokenTest is Test {
    Token public token;
    address public owner = makeAddr("owner");
    address public user1 = makeAddr("user1");
    address public user2 = makeAddr("user2");

    function setUp() public {
        vm.prank(owner);
        token = new Token();
    }

    function test_CreateInitialSupply() public {
        vm.prank(owner);
        token.create(user1, 1000 ether);
        assertEq(token.balanceOf(user1), 1000 ether);
    }

    function test_RevertWhen_NonOwnerTriesToCreate() public {
        vm.prank(user1);
        vm.expectRevert();
        token.create(user1, 1000 ether);
    }

    function test_IssueMoreTokens() public {
        vm.prank(owner);
        token.issue(user1, 500 ether);
        assertEq(token.balanceOf(user1), 500 ether);
    }

    function test_RetireTokens() public {
        vm.prank(owner);
        token.create(user1, 1000 ether);

        vm.prank(user1);
        token.retire(200 ether);
        
        assertEq(token.balanceOf(user1), 800 ether);
    }

//     // Substitua o testFuzz_Transfer existente por este
// function testFuzz_Transfer(uint96 amount) public {
//     // Não é necessário vm.assume, pois queremos testar os dois casos.
//     uint256 initialBalance = 1_000_000 ether;
//     vm.prank(owner);
//     token.create(user1, initialBalance);

//     vm.prank(user1);
    
//     // Cenário 1: O valor da transferência é válido (menor ou igual ao saldo)
//     if (amount <= initialBalance) {
//         token.transfer(user2, amount);
//         assertEq(token.balanceOf(user1), initialBalance - amount);
//         assertEq(token.balanceOf(user2), amount);
//     } 
//     // Cenário 2: O valor é inválido (maior que o saldo)
//     else {
//         // Esperamos que a transação reverta com o erro correto
//         vm.expectRevert(abi.encodeWithSelector(ERC20.ERC20InsufficientBalance.selector, user1, initialBalance, amount));
//         token.transfer(user2, amount);
//     }
// }
    
    function testFuzz_Transfer(uint96 amount) public {
        vm.assume(amount > 0);
        vm.prank(owner);
        token.create(user1, 1_000_000 ether);

        vm.prank(user1);
        token.transfer(user2, amount);

        assertEq(token.balanceOf(user1), 1_000_000 ether - amount);
        assertEq(token.balanceOf(user2), amount);
    }
}