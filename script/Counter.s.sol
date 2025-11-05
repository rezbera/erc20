// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {GLDToken} from "../src/Counter.sol";

contract CounterScript is Script {
    GLDToken public erc20;

    function setUp() public {}

    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        erc20 = new GLDToken();

        erc20.transfer(0x4Be03f781C497A489E3cB0287833452cA9B9E80B, 100000000);

        vm.stopBroadcast();
    }
}
