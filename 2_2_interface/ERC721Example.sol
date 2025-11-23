// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/utils/Counters.sol";

contract NFTToken is ERC721URIStorage {
    address public owner;
    using Counters for Counters.Counter;
    Counters.Counter private _tokenIdCounter;

    // 可选：为每个 NFT 存储元数据（metadata）的基础 URI
    string public _baseTokenURI;
    // name_ = "NFTToken", symbol_="NFTTK"
    constructor(string memory name_,
        string memory symbol_,
        string memory baseTokenURI_) ERC721(name_, symbol_) {
            owner = msg.sender;
            _baseTokenURI = baseTokenURI_;
    }

    function mintNFT(address to) public onlyOwner returns (uint256){
        uint256 tokenId = _tokenIdCounter.current();
        // 递增计数器，为下一次铸造做准备
        _tokenIdCounter.increment();
        // 使用 ERC721 中继承的 _safeMint 函数来铸造 NFT
        // _safeMint 会检查接收地址是否能正确处理 ERC721 代币
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, _baseTokenURI);
        return tokenId;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "NFTToken: caller is not the owner");
        _;
    }

    
}