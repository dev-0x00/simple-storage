// SPDX-License-Identifier: MIT
pragma solidity  0.8.30;

contract SimpleStore{

    uint256 public storedNumber;
    struct PersonInfo{
        uint256 personNumber;
        string  personName;
    }

    PersonInfo[] listOfPersonsInfo;
    mapping (string => uint256) public PersonNameToNumber;
    
    function storeNumber(uint256 _number) public virtual {
        storedNumber = _number;
    }

    function storePersonInfo(string memory _personName, uint256 _personNumber) public {
        listOfPersonsInfo.push(PersonInfo(_personNumber, _personName));
        PersonNameToNumber[_personName] = _personNumber;
    }

    function retrieveUserNumber(uint256 _userIndex) public view returns(uint256){
        return listOfPersonsInfo[_userIndex].personNumber;
    }

    function getNumber(string memory _name) public view returns(uint256){
        return PersonNameToNumber[_name];
    }

}