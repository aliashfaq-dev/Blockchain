// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {AliDollar} from "../src/AliDollar.sol";

interface Vm {
    function startBroadcast() external;
    function stopBroadcast() external;
}

contract DeployAliDollar {
    Vm internal constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));

    function run() external returns (AliDollar token) {
        vm.startBroadcast();
        token = new AliDollar(1_000_000_000); // 1000 AUSD deployer ko
        vm.stopBroadcast();
    }
}
