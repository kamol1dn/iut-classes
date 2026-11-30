// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract ClassFund {
    address public organiser;
    uint256 public goal;
    uint256 public raised;
    mapping(address => uint256) public given;

    constructor(uint256 goalWei) {
        organiser = msg.sender;
        goal = goalWei;
    }

    function give() public payable {
        require(raised < goal, "ClassFund: goal already reached");
        given[msg.sender] += msg.value;
        raised += msg.value;
    }

    function refund() public {
        require(raised < goal, "ClassFund: goal reached, no refunds");
        uint256 amount = given[msg.sender];
        require(amount > 0, "ClassFund: nothing to refund");
        given[msg.sender] = 0;
        raised -= amount;
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "ClassFund: payment failed");
    }

    function collect() public {
        require(msg.sender == organiser, "ClassFund: only the organiser");
        require(raised >= goal, "ClassFund: goal not reached");
        (bool ok, ) = organiser.call{value: raised}("");
        require(ok, "ClassFund: payment failed");
    }
}
