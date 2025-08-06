// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IToken} from "./interfaces/IToken.sol";

/// @notice Thrown when a sale with the given ID does not exist or is inactive.
error SaleNotFound();
/// @notice Thrown when an address other than the seller tries to modify a sale.
error NotSaleOwner();
/// @notice Thrown when a buyer tries to purchase more units than are available.
error NotEnoughUnits();
/// @notice Thrown when the buyer has not approved the contract to spend enough tokens.
error InsufficientAllowance();

/**
 * @title Community Contract
 * @author Cambiatus Team (Placeholder)
 * @notice This contract manages the core application logic, including community management,
 * a marketplace, and an incentive system. It interacts with an external Token contract
 * to handle all value transfers.
 */
contract Community is Ownable {
    /// @notice The immutable address of the external Token contract.
    IToken public immutable tokenContract;

    /// @notice Stores information about a created community.
    struct CommunityInfo {
        address creator; // The address that created the community.
        string name; // The name of the community.
        string description; // A description of the community.
    }

    /// @notice Stores the details of a sale listing in the marketplace.
    struct Sale {
        address seller; // The address of the user who listed the sale.
        string title; // The title of the sale item.
        uint256 pricePerUnit; // The price in tokens for a single unit of the item.
        uint256 unitsAvailable; // The number of units available for purchase.
        bool active; // The current status of the sale listing.
    }

    // --- State Variables ---

    /// @notice Mapping from a community ID to its details.
    mapping(uint256 => CommunityInfo) public communities;
    /// @notice Mapping from a sale ID to its details.
    mapping(uint256 => Sale) public sales;

    /// @notice Counter to generate unique community IDs.
    uint256 public nextCommunityId;
    /// @notice Counter to generate unique sale IDs.
    uint256 public nextSaleId;

    /**
     * @notice Sets the address of the Token contract used for all financial operations.
     * @param _tokenAddress The address of the deployed Token contract.
     */
    constructor(address _tokenAddress) Ownable(msg.sender) {
        tokenContract = IToken(_tokenAddress);
    }

    // --- Community Management Module ---

    /**
     * @notice Creates a new community within the ecosystem.
     * @dev Assigns a new unique ID and stores the community info.
     * @param name The name for the new community.
     * @param description A description for the new community.
     */
    function createCommunity(string memory name, string memory description) external {
        uint256 communityId = nextCommunityId++;
        communities[communityId] = CommunityInfo(msg.sender, name, description);
    }

    // ... TODO: Implement update and netlink functions ...

    // --- Marketplace Module ---

    /**
     * @notice Creates a new sale listing in the marketplace.
     * @dev Assigns a new unique ID and stores the sale info. The caller becomes the seller.
     * @param title The title of the item for sale.
     * @param pricePerUnit The price for each unit of the item.
     * @param units The number of units available for sale.
     */
    function createsale(string memory title, uint256 pricePerUnit, uint256 units) external {
        uint256 saleId = nextSaleId++;
        sales[saleId] = Sale(msg.sender, title, pricePerUnit, units, true);
    }

    /**
     * @notice Allows the seller to update an existing sale listing.
     * @dev The caller must be the original seller of the sale.
     * @param saleId The ID of the sale to update.
     * @param title The new title for the sale.
     * @param pricePerUnit The new price per unit.
     * @param units The new number of available units.
     */
    function updatesale(uint256 saleId, string memory title, uint256 pricePerUnit, uint256 units) external {
        Sale storage sale = sales[saleId];
        if (sale.seller == address(0)) revert SaleNotFound();
        if (msg.sender != sale.seller) revert NotSaleOwner();

        sale.title = title;
        sale.pricePerUnit = pricePerUnit;
        sale.unitsAvailable = units;
    }

    /**
     * @notice Allows the seller to permanently delete a sale listing.
     * @dev The caller must be the original seller.
     * @param saleId The ID of the sale to delete.
     */
    function deletesale(uint256 saleId) external {
        Sale storage sale = sales[saleId];
        if (sale.seller == address(0)) revert SaleNotFound();
        if (msg.sender != sale.seller) revert NotSaleOwner();

        delete sales[saleId];
    }

    /**
     * @notice Executes the purchase of one or more units from a sale.
     * @dev Caller must have approved this contract to spend the required amount of tokens.
     * Calls the external Token contract to perform the transfer.
     * @param saleId The ID of the sale to purchase from.
     * @param unitsToBuy The number of units to purchase.
     */
    function transfersale(uint256 saleId, uint256 unitsToBuy) external {
        Sale storage sale = sales[saleId];
        if (!sale.active) revert SaleNotFound();
        if (unitsToBuy > sale.unitsAvailable) revert NotEnoughUnits();

        uint256 totalCost = unitsToBuy * sale.pricePerUnit;

        sale.unitsAvailable -= unitsToBuy;

        // Calls the external Token contract to move funds from buyer to seller
        bool success = tokenContract.transferFrom(msg.sender, sale.seller, totalCost);
        if (!success) revert InsufficientAllowance();
    }
}
