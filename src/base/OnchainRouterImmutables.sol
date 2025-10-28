// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.7.6;
pragma abicoder v2;

import {IUniswapV3Factory} from "v3-core/contracts/interfaces/IUniswapV3Factory.sol";
import {IUniswapV2Factory} from "v2-core/contracts/interfaces/IUniswapV2Factory.sol";

abstract contract OnchainRouterImmutables {
    IUniswapV2Factory public immutable V2_FACTORY;
    IUniswapV3Factory public immutable V3_FACTORY;

    constructor(address _v2Factory, address _v3Factory) {
        V2_FACTORY = IUniswapV2Factory(_v2Factory);
        V3_FACTORY = IUniswapV3Factory(_v3Factory);
    }
}
