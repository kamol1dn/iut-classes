// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract ClassVote {
    string public question;
    uint256 public yes;
    uint256 public no;
    mapping(address => bool) public voted;

    constructor(string memory q) {
        question = q;
    }

    function vote(bool agree) public {
        require(!voted[msg.sender], "ClassVote: already voted");
        voted[msg.sender] = true;
        if (agree) yes += 1;
        else no += 1;
    }
}
