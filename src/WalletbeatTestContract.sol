// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

contract WalletbeatTestContract {
    error WalletbeatTestContract__ERC20CallFailed();
    error WalletbeatTestContract__ERC721CallFailed();
    address private immutable i_erc20Token;
    address private immutable i_erc721Token;

    constructor(address erc20, address erc721) {
        i_erc20Token = erc20;
        i_erc721Token = erc721;
    }

    function simulateFunction() external {
        (bool success,) = i_erc20Token.call(abi.encodeWithSignature("mint()"));
        if (!success) {
            revert WalletbeatTestContract__ERC20CallFailed();
        }
        (success,) = i_erc20Token.call(abi.encodeWithSignature("mint()"));
        if (!success) {
            revert WalletbeatTestContract__ERC721CallFailed();
        }
    }
}
