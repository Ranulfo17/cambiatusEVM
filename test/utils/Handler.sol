// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Token} from "../../src/Token.sol";
import {Community} from "../../src/Community.sol";

contract Handler is Test {
    Community community;
    Token token;
    address[] public actors;

    constructor(Community _community, Token _token) {
        community = _community;
        token = _token;

        // Create 5 actors for testing
        for (uint256 i = 0; i < 5; i++) {
            actors.push(makeAddr(string(abi.encodePacked("actor", i))));
        }
    }

    function createsale(uint96 price, uint96 units, uint8 actorIndex) public {
        address actor = actors[actorIndex % actors.length];
        vm.prank(actor);
        community.createsale("Fuzz Sale", price, units);
    }

    // ... adicione mais funções de handler para interagir com o contrato ...

    function getSumOfActorBalances() public view returns (uint256 sum) {
        for (uint256 i = 0; i < actors.length; i++) {
            sum += token.balanceOf(actors[i]);
        }
    }
}
