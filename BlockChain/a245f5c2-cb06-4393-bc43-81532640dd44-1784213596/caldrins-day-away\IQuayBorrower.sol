// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IQuayBorrower {
    function onQuayLoan(uint256 amount, bytes calldata data) external;
}
