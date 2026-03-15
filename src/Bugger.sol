// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

contract Bugger {
    
    function hello() public pure returns (string memory) {
        return "Hello, World!";
    }

    function first_bug() public pure returns (uint256) {
        return type(uint256).max + type(uint256).max;
    }

    // function second_bug() public {
    //     selfdestruct(payable(msg.sender));
    // }    

    function third_bug(address destination) public{
        require(destination != address(0), "Destination cannot be the zero address");
        payable(destination).transfer(address(this).balance);
    }
}