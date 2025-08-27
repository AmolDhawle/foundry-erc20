// SPDX-License-Identifier: MIT

pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "script/DeployOurToken.s.sol";
import {OurToken} from "src/OurToken.sol";

contract TestOurToken is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    address jack = makeAddr("jack");
    address jill = makeAddr("jill");

    uint256 public constant STARTING_BALANCE = 1000000 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(jack, STARTING_BALANCE);
    }

    function testJackBalance() public view {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(jack));
    }

    function testAllowances() public {
        uint256 initalAllowance = 1000;

        vm.prank(jack);
        ourToken.approve(jill, initalAllowance);

        uint256 transferAmount = 100;

        vm.prank(jill);
        ourToken.transferFrom(jack, jill, transferAmount);

        assertEq(ourToken.balanceOf(jill), transferAmount);
        assertEq(ourToken.balanceOf(jack), STARTING_BALANCE - transferAmount);
    }
}
