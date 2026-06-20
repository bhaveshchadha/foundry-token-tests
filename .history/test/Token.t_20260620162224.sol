// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken token;

    address alice = address(1);
    address bob = address(2);

    function setUp() public {
        token = new MyToken();
    }

    function testInitialSupply() public {
        assertEq(token.totalSupply(), 1000 ether);
        assertEq(token.balanceOf(address(this)), 1000 ether);
    }

    function testTransfer() public {
        token.transfer(alice, 100 ether);

        assertEq(token.balanceOf(alice), 100 ether);
        assertEq(token.balanceOf(address(this)), 900 ether);
    }

    function testApprove() public {
        token.approve(alice, 50 ether);

        assertEq(
            token.allowance(address(this), alice),
            50 ether
        );
    }

    function testTransferFrom() public {
        token.approve(alice, 100 ether);

        vm.prank(alice);

        token.transferFrom(
            address(this),
            bob,
            100 ether
        );

        assertEq(token.balanceOf(bob), 100 ether);
    }

    function testRevertTransferInsufficientBalance() public {
        vm.prank(alice);

        vm.expectRevert();

        token.transfer(bob, 1 ether);
    }
}