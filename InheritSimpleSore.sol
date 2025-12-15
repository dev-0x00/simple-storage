// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {SimpleStore} from "./SimpleStore.sol";

contract InheritSimpleSotore is SimpleStore{
    function newNumber() public pure returns(uint256){
        return 3456;
    }

    function storeNumber(uint256 _newNumber) public override  {
        storedNumber = _newNumber + 15;
    }
}