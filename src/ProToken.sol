// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// 1. Always import the "Upgradeable" variants
import "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/utils/PausableUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

// 2. Inherit from Initializable and Upgradeable parents
contract ProToken is 
    Initializable, 
    ERC20Upgradeable, 
    OwnableUpgradeable, 
    PausableUpgradeable 
{
    // Custom state variable (Occupies Slot 0 relative to this contract's layout)
    uint256 public maxSupply;

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        // 3. Lock the Implementation contract so it can't be initialized directly.
        // This is a security best practice for the logic contract itself.
        _disableInitializers();
    }

    // 4. The "Constructor" Replacement
    function initialize(
        string memory name, 
        string memory symbol, 
        uint256 _maxSupply,
        address initialOwner
    ) public initializer {
        
        // 5. Manually initialize ALL parents
        __ERC20_init(name, symbol);
        __Ownable_init(initialOwner);
        __Pausable_init();

        // 6. Set custom state variables
        maxSupply = _maxSupply;
    }

    // Example function using Parent logic
    function mint(address to, uint256 amount) public onlyOwner {
        require(totalSupply() + amount <= maxSupply, "Cap exceeded");
        _mint(to, amount);
    }

    // Example of overriding a parent function
    function _update(address from, address to, uint256 value) 
        internal 
        override(ERC20Upgradeable) 
        whenNotPaused 
    {
        super._update(from, to, value);
    }
    
    // 7. THE STORAGE GAP
    // Reserve 50 slots for future upgrades to THIS contract.
    // This protects any future contracts that might inherit from 'ProToken'.
    uint256[49] private __gap;
}