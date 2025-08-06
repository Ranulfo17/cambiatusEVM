// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IToken {
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function issue(address to, uint256 amount) external;
    function retire(uint256 amount) external;
}
