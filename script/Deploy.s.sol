// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Token} from "../src/Token.sol";
import {Community} from "../src/Community.sol";
import {Admin} from "../src/Admin.sol";

contract DeployScript is Script {
    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        // 1. Deploy Token contract
        Token token = new Token();
        console.log("Token deployed to:", address(token));

        // 2. Deploy Community contract, linking the Token contract
        Community community = new Community(address(token));
        console.log("Community deployed to:", address(community));

        // 3. Deploy Admin contract, linking both
        Admin admin = new Admin(address(token), address(community));
        console.log("Admin deployed to:", address(admin));

        // 4. Transfer ownership of contracts to the Admin contract
        token.transferOwnership(address(admin));
        community.transferOwnership(address(admin));
        console.log("Ownership of Token and Community transferred to Admin contract.");

        vm.stopBroadcast();
    }
}
