// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IToken} from "./interfaces/IToken.sol";
import {ICommunity} from "./interfaces/ICommunity.sol";

contract Admin is Ownable {
    IToken public tokenContract;
    ICommunity public communityContract;

    constructor(address _tokenAddress, address _communityAddress) Ownable(msg.sender) {
        tokenContract = IToken(_tokenAddress);
        communityContract = ICommunity(_communityAddress);
    }

    function migrate() external onlyOwner {
        // TODO: Implement data migration logic.
    }

    function clean() external onlyOwner {
        // TODO: Implement data cleaning logic.
    }

}
