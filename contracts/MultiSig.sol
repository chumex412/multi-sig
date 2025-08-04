// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract MultiSig {
  struct User {
    string name;
    address userAddress;
    bool isOwner;
  }

  struct Transaction {
    address to;
    uint256 value;
    bytes data;
    bool executed;
    uint256 confirmations;
  }

  mapping(address => User) public users;
  address[] private ownerAddresses;

  Transaction[] public transactions;

  constructor(string memory _name) {
    users[msg.sender] = User({name: _name, userAddress: msg.sender, isOwner: true});
    ownerAddresses.push(msg.sender);
  }

  event Deposit(address indexed ftom, uint256 value);
  event TransactionSubmitted(uint256 indexed txId, address indexed to, uint256 value);

  modifier ownerCheck {
    require(users[msg.sender].isOwner, "Only owners can perform this action");
    _;
  }

  function addUser(string calldata name, address userAddress) public ownerCheck(){
    require(userAddress != address(0), "This is not a valid address");

    users[userAddress] = User({name: name, userAddress: userAddress, isOwner:false});
  }

  function setOwnerRole(address userAddress) public ownerCheck() {
    require(userAddress != address(0), "This is not a valid address");

    users[userAddress].isOwner = true;
    ownerAddresses.push(userAddress);
  }

  function submitTransaction(address to, uint256 value, bytes calldata data) external ownerCheck(){
    uint256 txId = transactions.length;
    transactions.push(Transaction({
        to: to,
        value: value,
        data: data,
        executed: false,
        confirmations: 0
    }));

    emit TransactionSubmitted(txId, to, value);
  }

  function deposit() external payable {
    require(msg.value > 0, "Must send Ether");
    emit Deposit(msg.sender, msg.value);
  }

  receive() external payable {
    emit Deposit(msg.sender, msg.value);
  }
}