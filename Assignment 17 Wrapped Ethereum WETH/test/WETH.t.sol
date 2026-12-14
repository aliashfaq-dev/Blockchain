// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {WETH} from "../src/WETH.sol";

interface Vm {
    function prank(address sender) external;
    function deal(address account, uint256 amount) external;
    function expectRevert() external;
}

contract WETHTest {
    Vm internal constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));

    WETH internal weth;
    address internal ali = address(0xA11CE);
    address internal friend = address(0xF12E4D);

    function setUp() public {
        weth = new WETH();
        vm.deal(ali, 10 ether);
        vm.deal(friend, 1 ether);
    }

    // Test contract ko ETH receive karne ke liye.
    receive() external payable {}

    function testDepositMintsOneToOne() public {
        vm.prank(ali);
        weth.deposit{value: 1 ether}();
        require(weth.balanceOf(ali) == 1 ether, "1 ETH = 1 WETH");
        require(weth.totalSupply() == 1 ether, "supply 1");
        require(address(weth).balance == 1 ether, "ETH contract mein lock");
    }

    function testReceiveAlsoDeposits() public {
        vm.prank(ali);
        (bool success,) = address(weth).call{value: 2 ether}("");
        require(success, "plain ETH send ok");
        require(weth.balanceOf(ali) == 2 ether, "receive se WETH mila");
    }

    function testUnwrapPartReturnsEth() public {
        vm.prank(ali);
        weth.deposit{value: 3 ether}();
        uint256 ethBefore = ali.balance;
        vm.prank(ali);
        weth.withdraw(1 ether); // sirf hissa unwrap
        require(weth.balanceOf(ali) == 2 ether, "2 WETH baqi");
        require(ali.balance == ethBefore + 1 ether, "1 ETH wapas mila");
        require(weth.totalSupply() == 2 ether, "supply kam hui");
    }

    function testTransfer() public {
        vm.prank(ali);
        weth.deposit{value: 1 ether}();
        vm.prank(ali);
        weth.transfer(friend, 0.4 ether);
        require(weth.balanceOf(friend) == 0.4 ether, "friend ko WETH mila");
        require(weth.balanceOf(ali) == 0.6 ether, "ali ke paas 0.6");
    }

    function testApproveAndTransferFrom() public {
        vm.prank(ali);
        weth.deposit{value: 1 ether}();
        vm.prank(ali);
        weth.approve(friend, 0.5 ether);
        vm.prank(friend);
        weth.transferFrom(ali, friend, 0.5 ether);
        require(weth.balanceOf(friend) == 0.5 ether, "allowance se transfer");
        require(weth.allowance(ali, friend) == 0, "allowance khatam");
    }

    function testWithdrawMoreThanBalanceReverts() public {
        vm.prank(ali);
        weth.deposit{value: 1 ether}();
        vm.prank(ali);
        vm.expectRevert();
        weth.withdraw(2 ether);
    }
}
