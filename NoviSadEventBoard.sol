// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract NoviSadEventBoard {

    address public owner;

    struct EventInfo {
        string name;
        string location;
        uint256 date;
    }

    EventInfo public latestEvent;

    uint256 public eventCount;

    event NewEventAdded(
        string name,
        string location,
        uint256 date,
        address creator
    );

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can add events");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function addEvent(
        string memory _name,
        string memory _location,
        uint256 _date
    )
        external
        onlyOwner
    {
        require(bytes(_name).length > 0, "Event name cannot be empty");
        require(bytes(_location).length > 0, "Location cannot be empty");

        latestEvent = EventInfo(
            _name,
            _location,
            _date
        );

        eventCount++;

        emit NewEventAdded(
            _name,
            _location,
            _date,
            msg.sender
        );
    }

    function getLatestEvent()
        public
        view
        returns (
            string memory,
            string memory,
            uint256
        )
    {
        return (
            latestEvent.name,
            latestEvent.location,
            latestEvent.date
        );
    }

    function getEventCount()
        external
        view
        returns(uint256)
    {
        return eventCount;
    }
}
