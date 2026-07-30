// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./TradeToken.sol";


contract DocksideMarket {
    TradeToken public immutable crownCoin;
    TradeToken public immutable saltGoods;

    uint256 public crownReserve;
    uint256 public saltReserve;
    uint256 public immutable totalCargoMarks;
    bool public opened;

    constructor(address _crownCoin, address _saltGoods, uint256 _totalCargoMarks) {
        crownCoin = TradeToken(_crownCoin);
        saltGoods = TradeToken(_saltGoods);
        totalCargoMarks = _totalCargoMarks;
    }

    function openMarket() external {
        require(!opened, "MARKET_ALREADY_OPEN");

        crownReserve = crownCoin.balanceOf(address(this));
        saltReserve = saltGoods.balanceOf(address(this));

        require(crownReserve > 0 && saltReserve > 0, "EMPTY_MARKET");
        opened = true;
    }

    
    function valueCargoAsOneGood(uint256 cargoMarkAmount, int128 good) external view returns (uint256) {
        require(good == 0 || good == 1, "UNKNOWN_GOOD");

        uint256 reserve = good == 0 ? crownReserve : saltReserve;

        return (cargoMarkAmount * reserve) / totalCargoMarks;
    }

    function trade(int128 fromGood, int128 toGood, uint256 amountIn, uint256 minimumOut)
        external
        returns (uint256 amountOut)
    {
        require(opened, "MARKET_CLOSED");
        require(amountIn > 0, "ZERO_TRADE");
        require((fromGood == 0 && toGood == 1) || (fromGood == 1 && toGood == 0), "BAD_ROUTE");

        if (fromGood == 0) {
            amountOut = _amountOut(amountIn, crownReserve, saltReserve);
            require(amountOut >= minimumOut, "SLIPPAGE");
            require(saltReserve >= amountOut, "NO_SALT");

            require(crownCoin.transferFrom(msg.sender, address(this), amountIn), "PULL_COIN_FAILED");

            crownReserve += amountIn;
            saltReserve -= amountOut;

            require(saltGoods.transfer(msg.sender, amountOut), "SEND_SALT_FAILED");
        } else {
            amountOut = _amountOut(amountIn, saltReserve, crownReserve);
            require(amountOut >= minimumOut, "SLIPPAGE");
            require(crownReserve >= amountOut, "NO_COIN");

            require(saltGoods.transferFrom(msg.sender, address(this), amountIn), "PULL_SALT_FAILED");

            saltReserve += amountIn;
            crownReserve -= amountOut;

            require(crownCoin.transfer(msg.sender, amountOut), "SEND_COIN_FAILED");
        }
    }

    function _amountOut(uint256 amountIn, uint256 reserveIn, uint256 reserveOut) internal pure returns (uint256) {
        return (amountIn * reserveOut) / (reserveIn + amountIn);
    }
}
