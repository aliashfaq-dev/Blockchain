// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {AliToken} from "../src/AliToken.sol";
import {AliNFT} from "../src/AliNFT.sol";
import {NFTMarketplace} from "../src/NFTMarketplace.sol";

contract DeployNFTMarketplace is Script {
    uint256 public constant INITIAL_SUPPLY = 1000;

    function run() external returns (AliToken, AliNFT, NFTMarketplace) {
        vm.startBroadcast();
        AliToken token = new AliToken(INITIAL_SUPPLY);
        AliNFT nft = new AliNFT();
        NFTMarketplace marketplace = new NFTMarketplace(address(token), address(nft));
        vm.stopBroadcast();
        return (token, nft, marketplace);
    }
}
