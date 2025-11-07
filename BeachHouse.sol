// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

contract BeachHouseRental {
    address payable public owner;
    bool public available;
    uint public ratePerDay;

    event Log(address indexed sender, string message);

    constructor() {
        owner = payable(msg.sender);
        available = true;
        ratePerDay = 1 ether;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Must be the owner to use this function.");
        _;
    }

    // small addition: second modifier (keeps style consistent)
    modifier onlyWhenAvailable() {
        require(available, "Beach house not available");
        _;
    }

    // applied the new modifier
    function bookBeachHouse(uint numDays) public payable onlyWhenAvailable {
        uint minOffer = ratePerDay * numDays;
        require(msg.value >= minOffer, "Not enough ether provided");

        (bool sent, ) = owner.call{value: msg.value}("");
        require(sent, "Failed to send Ether");
       
        available = false;
        emit Log(msg.sender, "Beach house booked.");
    }

    function makeBeachHouseAvailable() public onlyOwner {
        available = true;
        emit Log(msg.sender, "Beach house is now available.");
    }

    function updateRate(uint newRate) public onlyOwner {
        ratePerDay = newRate;
        emit Log(msg.sender, "Owner updated beach house rate.");
    }

    // small addition: ownership transfer
    function transferOwnership(address payable newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid address");
        owner = newOwner;
        emit Log(msg.sender, "Ownership transferred.");
    }
}