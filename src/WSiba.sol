// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import { ERC20 } from '@openzeppelin/contracts/token/ERC20/ERC20.sol';
import { Ownable } from '@openzeppelin/contracts/access/Ownable.sol';

contract WSiba is  ERC20, Ownable {

    constructor() ERC20("WSiba", "WSIBA") Ownable(msg.sender){

    }

    function mint (address _to, uint256 value) public onlyOwner {
      _mint(_to,value);
    }

    function burn (address _to, uint256 value) public onlyOwner {
        _burn(_to, value);
    }
}