// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./TradeToken.sol";
import "./PublicStampDesk.sol";
import "./GoldhandCredit.sol";

contract DocksideSharehouse {
    TradeToken public immutable crownCoin;
    PublicStampDesk public immutable stampDesk;
    GoldhandCredit public immutable goldhandCredit;
    address public immutable purseIssuer;

    uint256 public recordedHoldings;
    uint256 public totalClaimMarks;

    mapping(address => uint256) public claimMarks;
    mapping(address => uint256) public travelPurseCredit;

    event GoodsLeft(address indexed visitor, uint256 crownCoinAmount, uint256 claimMarkAmount);

    event HoldingsRecounted(uint256 previousHoldings, uint256 newHoldings);

    event ClaimRedeemed(address indexed visitor, uint256 claimMarkAmount, uint256 crownCoinAmount);

    constructor(
        address _crownCoin,
        address _stampDesk,
        address _goldhandCredit,
        address _purseIssuer,
        uint256 sailorClaimMarks,
        uint256 openingHoldings
    ) {
        crownCoin = TradeToken(_crownCoin);
        stampDesk = PublicStampDesk(_stampDesk);
        goldhandCredit = GoldhandCredit(_goldhandCredit);
        purseIssuer = _purseIssuer;

        
        claimMarks[address(0xBEEF)] = sailorClaimMarks;
        totalClaimMarks = sailorClaimMarks;
        recordedHoldings = openingHoldings;
    }

    function creditTravelPurse(address visitor, uint256 amount) external {
        require(msg.sender == purseIssuer, "NOT_PURSE_ISSUER");

        travelPurseCredit[visitor] += amount;
    }

    
    function leaveGoods(uint256 crownCoinAmount) external returns (uint256 claimMarkAmount) {
        require(crownCoinAmount > 0, "ZERO_GOODS");
        require(goldhandCredit.activeBorrower() == address(0), "LOAN_ACTIVE");

        uint256 purseCredit = travelPurseCredit[msg.sender];
        require(purseCredit >= crownCoinAmount, "NO_TRAVEL_PURSE");
        travelPurseCredit[msg.sender] = purseCredit - crownCoinAmount;

        if (totalClaimMarks == 0) {
            claimMarkAmount = crownCoinAmount * 1e12;
        } else {
            claimMarkAmount = (crownCoinAmount * totalClaimMarks) / recordedHoldings;
        }

        require(claimMarkAmount > 0, "ZERO_CLAIM");

        require(crownCoin.transferFrom(msg.sender, address(this), crownCoinAmount), "COIN_TRANSFER_FAILED");

        claimMarks[msg.sender] += claimMarkAmount;
        totalClaimMarks += claimMarkAmount;
        recordedHoldings += crownCoinAmount;

        emit GoodsLeft(msg.sender, crownCoinAmount, claimMarkAmount);
    }

    
    function recountHoldings(bytes calldata stampedOrder) external {
        bytes memory result = stampDesk.readStampedOrder(stampedOrder);

        uint256 newHoldings = abi.decode(result, (uint256));

        emit HoldingsRecounted(recordedHoldings, newHoldings);

        recordedHoldings = newHoldings;
    }

    
    function redeemClaim(uint256 claimMarkAmount) external {
        require(claimMarkAmount > 0, "ZERO_CLAIM");
        require(claimMarks[msg.sender] >= claimMarkAmount, "NOT_ENOUGH_CLAIMS");

        uint256 crownCoinAmount = (claimMarkAmount * recordedHoldings) / totalClaimMarks;

        claimMarks[msg.sender] -= claimMarkAmount;
        totalClaimMarks -= claimMarkAmount;

        require(crownCoin.transfer(msg.sender, crownCoinAmount), "PAYOUT_FAILED");

        emit ClaimRedeemed(msg.sender, claimMarkAmount, crownCoinAmount);
    }
}
