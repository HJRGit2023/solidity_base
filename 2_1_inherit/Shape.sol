// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

abstract contract Shape {
    function area(uint x,uint y) public virtual returns (uint);
}

contract Square is Shape{
    function area(uint x, uint y) public pure override returns (uint) {
        return x*y;
    }
}

contract Circle is Shape{
    // 圆周率π的近似值（放大1e18倍，即3.141592653589793）
    uint public constant PI = 3141592653589793000;
    function area(uint x, uint y) public pure override returns (uint) {
        require(x == y, "Circle is r must same");
        return PI*x*x/1e18;
    }
}

