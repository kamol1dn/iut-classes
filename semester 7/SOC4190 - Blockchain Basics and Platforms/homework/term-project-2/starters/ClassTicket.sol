// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "@openzeppelin/contracts@5.6.1/token/ERC721/ERC721.sol";

contract ClassTicket is ERC721 {
    uint256 public price = 0.01 ether;
    uint256 public seats = 100;
    uint256 public sold;

    constructor() ERC721("INHA Spring Concert", "TKT") {}

    function buy() public payable {
        require(msg.value == price, "ClassTicket: wrong price");
        require(sold < seats, "ClassTicket: sold out");
        sold += 1;
        _mint(msg.sender, sold);
    }
}
