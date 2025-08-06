// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {StdInvariant} from "forge-std/StdInvariant.sol";
import {Token} from "../src/Token.sol";
import {Community} from "../src/Community.sol";
import {Handler} from "./utils/Handler.sol";

contract InvariantTest is StdInvariant, Test {
    Token token;
    Community community;
    Handler handler;

    function setUp() public {
        token = new Token();
        community = new Community(address(token));
        handler = new Handler(community, token);

        // Initial setup for the handler
        token.create(address(handler), 1_000_000 ether);

        targetContract(address(handler));
    }

    function invariant_TokenSupplyIsConsistent() public view {
        // A soma dos saldos mais o que está no contrato handler deve ser igual ao supply inicial.
        uint256 calculatedSupply = handler.getSumOfActorBalances() + token.balanceOf(address(handler));
        assertEq(token.totalSupply(), calculatedSupply, "Token supply invariant violated");
    }
}
