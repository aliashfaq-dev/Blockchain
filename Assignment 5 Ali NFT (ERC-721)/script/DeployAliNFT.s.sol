// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {AliNFT} from "../src/AliNFT.sol";

contract DeployAliNFT is Script {
    function run() external returns (AliNFT) {
        vm.startBroadcast();
        AliNFT nft = new AliNFT();
        vm.stopBroadcast();
        return nft;
    }
}
