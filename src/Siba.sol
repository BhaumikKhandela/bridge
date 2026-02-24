// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import { ERC20 } from '@openzeppelin/contracts/token/ERC20/ERC20.sol';
import { Ownable } from '@openzeppelin/contracts/access/Ownable.sol';

contract Siba is  ERC20, Ownable {

    constructor() ERC20("Siba", "SIBA") Ownable(msg.sender){

    }

    function mint (address _to, uint256 value) public onlyOwner {
      _mint(_to,value);
    }
}