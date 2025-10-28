// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.7.6;

import {Script, console2} from "forge-std/Script.sol";
import {OnchainRouter} from "../src/OnchainRouter.sol";

contract DeployOnchainRouter is Script {
    address constant V2_FACTORY = 0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f;
    address constant V3_FACTORY = 0x1F98431c8aD98523631AE4a59f267346ea31F984;
    address constant WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();
        OnchainRouter router = new OnchainRouter(V2_FACTORY, V3_FACTORY, WETH);
        console2.log("OnchainRouter deployed at", address(router));
    }
}
