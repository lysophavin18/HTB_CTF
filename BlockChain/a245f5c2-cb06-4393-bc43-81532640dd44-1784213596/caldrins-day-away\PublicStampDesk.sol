// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PublicStampDesk {
    address public immutable keeper;

    mapping(bytes32 => bool) public approvedReading;

    event ReadingApproved(bytes32 indexed orderHash);

    constructor() {
        keeper = msg.sender;
    }

    modifier onlyKeeper() {
        require(msg.sender == keeper, "NOT_KEEPER");
        _;
    }

    function approveReading(bytes calldata stampedOrder) external onlyKeeper {
        bytes32 orderHash = keccak256(stampedOrder);

        approvedReading[orderHash] = true;
        emit ReadingApproved(orderHash);
    }

    function readStampedOrder(bytes calldata stampedOrder) external view returns (bytes memory result) {
        (address target, bytes memory callData) = abi.decode(stampedOrder, (address, bytes));

        require(target != address(0), "ZERO_TARGET");
        require(callData.length >= 4, "MISSING_STAMP");

        require(approvedReading[keccak256(stampedOrder)], "STAMP_NOT_ACCEPTED");

        (bool ok, bytes memory returnedData) = target.staticcall(callData);

        require(ok, "READING_FAILED");

        return returnedData;
    }
}
