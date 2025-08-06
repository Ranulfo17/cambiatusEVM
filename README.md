# Cambiatus Smart Contracts

This repository contains the Solidity smart contracts for the Cambiatus ecosystem, a platform for creating and managing community-based digital currencies. The architecture is designed to be modular, secure, and extensible, built using the [Foundry](https://github.com/foundry-rs/foundry) framework.

This project represents the EVM-based evolution of the original Cambiatus contracts, migrating from a C++/EOSIO architecture to Solidity.

## Architecture Overview

The system is built upon a three-contract architecture to ensure a clear separation of concerns between asset management, application logic, and administration.

* **`Token.sol`**: A dedicated contract that manages the core digital asset. It handles the token's lifecycle, including creation, issuance, transfers, and custom features like expiration.
* **`Community.sol`**: The main application logic contract. It orchestrates all community-related activities, including a marketplace and an incentive system, by interacting with the `Token.sol` contract for all value transfers.
* **`Admin.sol`**: A privileged contract responsible for system maintenance, data migration, and other administrative tasks. It acts as the owner of the other two contracts for enhanced security.

## Core Contracts

### `Token.sol`
An `ERC20`-compliant token with extended functionalities.
* **Responsibilities:** Manages token supply (`create`, `issue`), value transfer (`transfer`), token burning (`retire`), and custom logic for expiration (`setexpiry`) and account initialization (`initacc`).

### `Community.sol`
The heart of the application's business logic.
* **Responsibilities:**
    * **Community Management:** `create`, `update`, `netlink`.
    * **Marketplace:** `createsale`, `updatesale`, `deletesale`, `transfersale`.
    * **Incentives & Objectives:** `newobjective`, `claimaction`, `verifyclaim`.

### `Admin.sol`
A simple, secure contract for system governance.
* **Responsibilities:** Handles administrative tasks like data migrations (`migrate`), data cleanup (`clean`), and index management (`setindices`), callable only by the ultimate system owner.

## Getting Started

### Prerequisites
- [Git](https://git-scm.com/book/en/v2/Getting-Started-Installing-Git)
- [Foundry](https://book.getfoundry.sh/getting-started/installation)

### Installation & Setup

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/Ranulfo17/cambiatusEVM.git](https://github.com/Ranulfo17/cambiatusEVM.git)
    cd cambiatusEVM
    ```

2.  **Install dependencies:**
    Foundry manages dependencies using `git submodules`.
    ```bash
    forge install
    ```

3.  **Set up environment variables:**
    Create a `.env` file by copying the example. This file will store your private keys and RPC URLs.
    ```bash
    cp .env.example .env
    ```
    Now, fill in the variables in the `.env` file:
    ```
    # Example for Scroll Sepolia Testnet
    SCROLL_SEPOLIA_RPC_URL=[https://sepolia-rpc.scroll.io/](https://sepolia-rpc.scroll.io/)
    SCROLLSCAN_API_KEY=YOUR_SCROLLSCAN_API_KEY
    PRIVATE_KEY=YOUR_DEPLOYER_PRIVATE_KEY
    ```
    > **Note:** The `.env` file is included in `.gitignore` to prevent committing sensitive keys.

## Development Workflow

### Compile Contracts
```bash
forge build