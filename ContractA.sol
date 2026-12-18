// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ContractA {
    uint256 public number;
    address public sender;
    address public contractAddress;

    function useDelegateCall(address _target, uint256 _number) public {
        (bool success, ) = _target.delegatecall(
            abi.encodeWithSignature("setNumber(uint256)", _number)
        );

        require(success, "Delegatecall failed");
    }
}
