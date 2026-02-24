// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import { IERC20 } from '@openzeppelin/contracts/token/ERC20/IERC20.sol';
import { Ownable } from '@openzeppelin/contracts/access/Ownable.sol';


contract BridgeETH is Ownable {
    mapping ( address => uint256 ) public pendingBalance;
    uint256 public totalAmount;
    address public TokenAddress;

    event Deposit (address indexed depositor, uint256 amount);

     constructor (address _tokenAddress) Ownable(msg.sender) {
      TokenAddress = _tokenAddress;
     }

    function deposit (IERC20 _tokenAddress,uint256 _amount) public {
        require(address(_tokenAddress) == TokenAddress, "Invalid token address");
        require(_tokenAddress.allowance(msg.sender, address(this)) >= _amount, "Insufficient allownace");
        require(_tokenAddress.transferFrom(msg.sender, address(this), _amount));
        emit Deposit(msg.sender,_amount);
       
    }
    
    function withdraw (IERC20 _tokenAddress, uint256 _amount) public {
        require(address(_tokenAddress) == TokenAddress, "Invalid token address");
        require(pendingBalance[msg.sender] >= _amount, "Insufficient balance");
        _tokenAddress.transfer(msg.sender, _amount);
    }

    function burnedOnOtherSide() public onlyOwner {
     
    }
 }
