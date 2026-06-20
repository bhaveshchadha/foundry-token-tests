// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";

contract MyTokenTest is Test {
    Token token;
    address alice = address(1);
    address bob = address(2);
    function setUp() public {
        token = new Token("Bhavesh", "BHA", 10000);
    }

    function testName() public {
        assertEq(token.name(), "Bhavesh");
        assertEq(token.symbol(), "BHA");
    }

    function testTotalSupply() public {
        assertEq(token.totalSupply, 10000 * 10 ** 18);
    }

    function testTransfer() public {
        token.transfer(alice, 100 ether);

        assertEq(token.balanceOf(alice), 100 ether);
        assertEq(token.balanceOf(address(this)), 900 ether);
    }

    function testRevertTransferInsufficientBalance() public {
        vm.prank(alice);

        vm.expectRevert();

        token.transfer(bob, 1 ether);
    }
}
