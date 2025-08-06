// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

error ExpiryAlreadySet();
error ExpiryNotSet();

contract Token is ERC20, Ownable {
    struct ExpiryInfo {
        uint256 expirationTimestamp;
    }

    mapping(uint256 => ExpiryInfo) public expiryDetails;
    uint256 public nextTokenIdToSetExpiry;

    constructor() ERC20("Cambiatus", "CMB") Ownable(msg.sender) {}

    /// @notice Creates the initial supply for the token ecosystem.
    /// @param initialOwner The address to receive the initial supply.
    /// @param initialSupply The amount of tokens to mint initially.
    function create(address initialOwner, uint256 initialSupply) external onlyOwner {
        _mint(initialOwner, initialSupply);
    }

    /// @notice Updates token metadata (functionality placeholder).
    function update() external onlyOwner {
        // TODO: Implement token update logic if necessary.
    }

    /// @notice Mints new tokens and assigns them to a recipient.
    /// @param to The address that will receive the new tokens.
    /// @param amount The amount of tokens to mint.
    function issue(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }

    /// @notice Burns a specified amount of tokens from the caller's balance.
    /// @param amount The amount of tokens to burn.
    function retire(uint256 amount) external {
        _burn(msg.sender, amount);
    }

    /// @notice Sets an expiration timestamp for a batch of tokens.
    /// @param expirationTimestamp The Unix timestamp when the tokens expire.
    function setexpiry(uint256 expirationTimestamp) external onlyOwner {
        uint256 tokenId = nextTokenIdToSetExpiry;
        if (expiryDetails[tokenId].expirationTimestamp != 0) {
            revert ExpiryAlreadySet();
        }
        expiryDetails[tokenId].expirationTimestamp = expirationTimestamp;
        nextTokenIdToSetExpiry++;
    }

    /// @notice Initializes an account (handled by ERC20 transfer).
    function initacc() external {
        // A conta é inicializada na primeira transferência de token para o endereço.
        // Nenhuma ação explícita é necessária aqui.
    }
}
