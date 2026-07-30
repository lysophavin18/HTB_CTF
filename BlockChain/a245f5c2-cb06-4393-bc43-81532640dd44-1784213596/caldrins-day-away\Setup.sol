// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./TradeToken.sol";
import "./DocksideMarket.sol";
import "./GoldhandCredit.sol";
import "./PublicStampDesk.sol";
import "./DocksideSharehouse.sol";

contract Setup {
    uint256 public constant MARKET_SEED = 1_000_000e6;
    uint256 public constant SHAREHOUSE_HOLDINGS = 1_000_000e6;
    uint256 public constant GOLHAND_LIQUIDITY = 90_000_000e6;
    uint256 public constant TOTAL_CARGO_MARKS = 1_000_000e6;
    uint256 public constant SHAREHOUSE_CARGO_POSITION = 1_000_000e6;
    uint256 public constant SAILOR_CLAIM_MARKS = 990_000 ether;
    uint256 public constant TRAVEL_PURSE = 10_000e6;
    uint256 public constant SOLVE_THRESHOLD = 150_000e6;

    TradeToken public immutable crownCoin;
    TradeToken public immutable saltGoods;
    DocksideMarket public immutable quayMarket;
    GoldhandCredit public immutable goldhandCredit;
    PublicStampDesk public immutable stampDesk;
    DocksideSharehouse public immutable sharehouse;

    bool public travelPurseTaken;

    event TravelPurseTaken(address indexed investigator, uint256 amount);

    constructor() {
        crownCoin = new TradeToken("Crown Coin", "CROWN", 6);

        saltGoods = new TradeToken("Dockside Salt", "SALT", 6);

        quayMarket = new DocksideMarket(address(crownCoin), address(saltGoods), TOTAL_CARGO_MARKS);

        goldhandCredit = new GoldhandCredit(address(crownCoin));

        stampDesk = new PublicStampDesk();

        sharehouse = new DocksideSharehouse(
            address(crownCoin),
            address(stampDesk),
            address(goldhandCredit),
            address(this),
            SAILOR_CLAIM_MARKS,
            SHAREHOUSE_HOLDINGS
        );

        crownCoin.mint(address(quayMarket), MARKET_SEED);

        saltGoods.mint(address(quayMarket), MARKET_SEED);

        quayMarket.openMarket();

        crownCoin.mint(address(goldhandCredit), GOLHAND_LIQUIDITY);

        crownCoin.mint(address(sharehouse), SHAREHOUSE_HOLDINGS);

        stampDesk.approveReading(buildPublicRecountOrder());
    }

    function takeTravelPurse() external {
        require(!travelPurseTaken, "PURSE_ALREADY_TAKEN");

        travelPurseTaken = true;

        crownCoin.mint(msg.sender, TRAVEL_PURSE);

        sharehouse.creditTravelPurse(msg.sender, TRAVEL_PURSE);

        emit TravelPurseTaken(msg.sender, TRAVEL_PURSE);
    }

    function buildPublicRecountOrder() public view returns (bytes memory) {
        bytes memory callData =
            abi.encodeWithSelector(DocksideMarket.valueCargoAsOneGood.selector, SHAREHOUSE_CARGO_POSITION, int128(0));

        return abi.encode(address(quayMarket), callData);
    }

    function isSolved() external view returns (bool) {
        return crownCoin.balanceOf(address(sharehouse)) < SOLVE_THRESHOLD;
    }
}
