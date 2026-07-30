// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./TradeToken.sol";
import "./IQuayBorrower.sol";

contract GoldhandCredit {
    TradeToken public immutable coin;
    address public activeBorrower;

    constructor(address _coin) {
        coin = TradeToken(_coin);
    }

    function borrowForOneCall(uint256 amount, bytes calldata data) external {
        require(activeBorrower == address(0), "LOAN_ACTIVE");

        uint256 balanceBefore = coin.balanceOf(address(this));
        require(amount <= balanceBefore, "NOT_ENOUGH_COIN");

        require(coin.transfer(msg.sender, amount), "LOAN_FAILED");

        activeBorrower = msg.sender;
        IQuayBorrower(msg.sender).onQuayLoan(amount, data);
        activeBorrower = address(0);

        require(coin.balanceOf(address(this)) >= balanceBefore, "DEBT_NOT_RETURNED");
    }
}
