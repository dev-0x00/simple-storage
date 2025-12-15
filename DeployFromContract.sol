// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {SimpleStore} from "./SimpleStore.sol";

contract StoreFactory{
    SimpleStore[] public _listOfsimpleStore;

    function createSimpleStoreContract() public {
        SimpleStore _simpleStore = new SimpleStore();
        _listOfsimpleStore.push(_simpleStore);
    }

    function sFStoreUserInfo(uint256 _addressIndex, uint256 _userNumber, string memory _userName) public {
        SimpleStore _userStore = _listOfsimpleStore[_addressIndex];
        _userStore.storePersonInfo(_userName, _userNumber);
    }

    function sFget(uint256 _addressIndex, string memory _userName) public view returns(uint256){
        SimpleStore _simpleStore = _listOfsimpleStore[_addressIndex];
        return _simpleStore.getNumber(_userName);
    }

}