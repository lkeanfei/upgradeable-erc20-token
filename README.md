# ProToken (Upgradeable ERC20)

This project implements an **Upgradeable ERC20 Token** (`ProToken`) using the [OpenZeppelin Upgradeable Contracts](https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable) library and [Foundry](https://book.getfoundry.sh/).

It utilizes the **Transparent Proxy** pattern to allow for future logic upgrades while preserving state (balances, allowances, etc.).

## Features

- **ERC20 Standard**: Standard fungible token implementation.
- **Ownable**: Access control for administrative functions.
- **Pausable**: Ability to pause token transfers in emergencies.
- **Upgradeable**: Logic can be swapped out by the Proxy Admin.
- **Storage Gap**: includes a `__gap` for future storage layout compatibility.

## Prerequisites

Ensure you have the following installed:

-   **[Foundry](https://getfoundry.sh/)**: The Ethereum development framework used for this project.
-   **Git**: For version control and dependency management.

## Installation

1.  **Clone the repository:**
    ```bash
    git clone <your-repo-url>
    cd <your-repo-directory>
    ```

2.  **Install dependencies:**
    ```bash
    forge install
    ```

3.  **Build the project:**
    ```bash
    forge build
    ```

## Configuration

Create a `.env` file in the root directory to store your private key and other secrets. **DO NOT commit this file to version control.**

```bash
cp .env.example .env
```

Edit the `.env` file:

```dotenv
PRIVATE_KEY=your_private_key_here
RPC_URL=https://eth-sepolia.g.alchemy.com/v2/your_api_key
ETHERSCAN_API_KEY=your_etherscan_api_key
```

*Note: The deployment script currently looks for `PRIVATE_KEY` globally or via the `.env` mechanism supported by Foundry.*

## Usage

### Testing

Run the test suite:

```bash
forge test
```

### Deployment

The deployment is handled by the `script/DeployProToken.s.sol` script. This script deploys a **Transparent Proxy** pointing to the `ProToken` implementation.

**To deploy to a local testnet (Anvil):**

1.  Start Anvil:
    ```bash
    anvil
    ```

2.  Run the deployment script:
    ```bash
    forge script script/DeployProToken.s.sol --rpc-url http://127.0.0.1:8545 --broadcast
    ```

**To deploy to a live network (e.g., Sepolia):**

```bash
forge script script/DeployProToken.s.sol --rpc-url <your_rpc_url> --broadcast --verify
```

### Upgrading

To upgrade the contract, you will need to:
1.  Deploy a new implementation contract.
2.  Call `upgradeTo` (or `upgradeToAndCall`) on the ProxyAdmin contract, pointing the proxy to the new implementation address.

*Note: This repository currently includes the initial deployment script. Future upgrade scripts would follow a similar pattern using the `openzeppelin-foundry-upgrades` library.*

## Contract Architecture

-   **`src/ProToken.sol`**: The implementation contract containing the logic.
    -   Initializes `ERC20`, `Ownable`, and `Pausable`.
    -   `initialize(...)` replaces the constructor.
    -   Safe for upgrades (includes `_disableInitializers()` in the constructor).
-   **`script/DeployProToken.s.sol`**: Foundry script to deploy the proxy and initialize it.

## License

This project is licensed under the **MIT License**.
