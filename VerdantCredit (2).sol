// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract VerdantCredit is ERC721URIStorage, Ownable {
    uint256 public tokenCounter;

    struct EcoAction {
        string ecoCategory; // e.g. "Organic Farming", "Agroforestry"
        string practiceType; // e.g. "Composting", "Irrigation", "Tree Planting"
        string industryTag; // e.g. "Agriculture", "Retail", "Education"
        string scope; // Scope 1, 2, or 3
        uint256 carbonValue; // kg CO2e
        uint256 verificationScore; // AI score (0–100)
    }

    mapping(uint256 => EcoAction) public tokenDetails;

    constructor() ERC721("VerdantCredit", "VDC") {
        tokenCounter = 0;
    }

    function mintVerdantCredit(
        address recipient,
        string memory tokenURI,
        string memory ecoCategory,
        string memory practiceType,
        string memory industryTag,
        string memory scope,
        uint256 carbonValue,
        uint256 verificationScore
    ) public onlyOwner {
        require(verificationScore >= 70, "AI verification score too low");

        uint256 newTokenId = tokenCounter;
        _safeMint(recipient, newTokenId);
        _setTokenURI(newTokenId, tokenURI);

        tokenDetails[newTokenId] = EcoAction(
            ecoCategory,
            practiceType,
            industryTag,
            scope,
            carbonValue,
            verificationScore
        );

        tokenCounter++;
    }

    function getEcoAction(
        uint256 tokenId
    ) public view returns (EcoAction memory) {
        require(_exists(tokenId), "Token does not exist");
        return tokenDetails[tokenId];
    }
}
