// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import {ProToken} from "../src/ProToken.sol"; // Adjust path to your contract
import {Upgrades} from "openzeppelin-foundry-upgrades/Upgrades.sol";

contract DeployProToken is Script {
    function run() external {
        // 1. Setup variables for initialization
        // We need the private key of the deployer
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployerAddress = vm.addr(deployerPrivateKey);

        vm.startBroadcast(deployerPrivateKey);

        // 2. Prepare the initializer arguments
        // Corresponds to: initialize(name, symbol, maxSupply, initialOwner)
        string memory name = "ProToken";
        string memory symbol = "PRO";
        uint256 maxSupply = 1000000 * 1e18;
        address owner = deployerAddress; // The address that will own the token logic

        // 3. Encode the initializer function call
        // This creates the "data" payload that the Proxy sends to the Implementation
        bytes memory data = abi.encodeCall(
            ProToken.initialize, 
            (name, symbol, maxSupply, owner)
        );

        // 4. Deploy the Proxy using the library
        // Argument 1: The filename of your contract ("ProToken.sol")
        // Argument 2: The owner of the *ProxyAdmin* (who can upgrade the contract later)
        // Argument 3: The initialization data
        address proxy = Upgrades.deployTransparentProxy(
            "ProToken.sol", 
            deployerAddress, 
            data
        );

        console.log("ProToken Proxy Deployed at:", proxy);

        vm.stopBroadcast();
    }
}