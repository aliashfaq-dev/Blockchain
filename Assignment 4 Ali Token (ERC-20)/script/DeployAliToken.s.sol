// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {AliToken} from "../src/AliToken.sol";

contract DeployAliToken is Script {
    uint256 public constant INITIAL_SUPPLY = 1000;

    function run() external returns (AliToken) {
        vm.startBroadcast();
        AliToken token = new AliToken(INITIAL_SUPPLY);
        vm.stopBroadcast();
        return token;
    }
}
