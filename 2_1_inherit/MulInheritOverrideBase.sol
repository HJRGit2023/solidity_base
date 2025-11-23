// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Base1 {
    function foo() virtual public {}
}

contract Base2 {
    function foo() virtual public {}
}

contract Inherited is Base1, Base2 {
    function foo() public override(Base1, Base2) {}
}