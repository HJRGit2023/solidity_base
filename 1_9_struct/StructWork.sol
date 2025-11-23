// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StructWork {
    struct Product {
        uint ID; // 结构体中用的是';'而不是','
        string name; 
        uint price;
        uint stock;
    }
    mapping(uint => Product) products;
    uint public productCount;
    function createProduct(string memory _name, uint _price, uint _stock) public {
        productCount++;
        products[productCount] = Product(productCount, _name, _price, _stock);
    }

    function updateProductStock(uint _productId, uint _newStock) public {
        // 如果这里用memory,会提示Warning: Function state mutability can be restricted to view
        // 函数的状态可变性可以被限制为只读模式。
        Product memory product = products[_productId];
        // 这里的product是一个局部变量，修改它不会影响到原始的mapping
        // 所以这里的修改是无效的
        product.stock = _newStock;
        
        // 增加这句可以修改products成功，但是消耗更大，需要去掉public后的view
        products[_productId] = product; 
    }

    function getProduct(uint _productId) public view returns (string memory, uint price,uint stock){
        Product memory product = products[_productId];
        return (product.name, product.price, product.stock);
    }

}