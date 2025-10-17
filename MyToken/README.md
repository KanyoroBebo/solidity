## 🪙 MyToken – Simple ERC-20-Like Token

### 📖 Overview

**MyToken** is a beginner-friendly smart contract written in **Solidity** that demonstrates the core concepts of a token system similar to the **ERC-20 standard**.
It allows you to **mint**, **burn**, and **transfer** tokens between addresses, with built-in ownership control and custom error handling for better gas efficiency.

---

### ⚙️ Features

* 🧱 **Token Metadata**: Name, symbol, and decimals.
* 💰 **Minting**: Owner can create (mint) new tokens.
* 🔥 **Burning**: Any user can destroy (burn) their tokens.
* 🔄 **Transfers**: Send tokens between addresses.
* 🧑‍💼 **Ownership Control**: Only the owner can mint.
* 🚫 **Custom Errors**: Efficient validation using Solidity’s `error` feature.
* 🧩 **Events**: Logs for `Transfer`, `Mint`, and `Burn` for easy tracking.

---

### 🧠 How It Works

| Function                                 | Purpose                                                           | Access                        |
| ---------------------------------------- | ----------------------------------------------------------------- | ----------------------------- |
| `constructor()`                          | Initializes token name, symbol, decimals, supply, and sets owner. | Called once during deployment |
| `mint(address _to, uint256 _amount)`     | Creates new tokens and assigns to `_to`.                          | Owner only                    |
| `burn(uint256 _amount)`                  | Destroys tokens from sender’s balance.                            | Public                        |
| `transfer(address _to, uint256 _amount)` | Sends tokens to another address.                                  | Public                        |
| `balanceOf(address _account)`            | Returns the balance of any account.                               | View                          |

**Modifiers:**

* `onlyOwner` → Restricts functions to the contract owner.
* `validAddress` → Ensures address is not the zero address.

**Custom Errors:**

* `InvalidAddress()` → Thrown when zero address used.
* `NotOwner()` → Thrown when non-owner tries restricted action.
* `InsufficientBalance(available, required)` → When user tries to send/burn more than they own.

---

### 🧾 Deployment Guide (Remix IDE)

1. Open **[Remix IDE](https://remix.ethereum.org/)**.
2. Create a new file:

   ```
   /MyToken.sol
   ```
3. Paste your Solidity code.
4. Compile with **Solidity v0.8.x** compiler.
5. Go to **Deploy & Run Transactions** tab.
6. Choose **Remix VM (Cancun)** for local testing or **Injected Provider (MetaMask)** for Sepolia testnet.
7. Deploy with your constructor arguments:

   ```
   _name: "MyToken"
   _symbol: "MTK"
   _decimals: 18
   _initialSupply: 1000000
   ```
8. Test `mint()`, `burn()`, and `transfer()` in Remix.
9. (Optional) Deploy to **Sepolia Testnet** using MetaMask to simulate real blockchain behavior.

---

### 🧪 Example Interaction

| Action                    | Expected Behavior                          |
| ------------------------- | ------------------------------------------ |
| Mint tokens to an address | Increases `totalSupply` and target balance |
| Burn tokens               | Decreases `totalSupply` and your balance   |
| Transfer tokens           | Moves balance between addresses            |
| Check balance             | Returns your address’s token amount        |

---

### 📦 Project Structure

```
/MyToken.sol
/README.md
```

---

### 🛠️ Tools Used

* **Solidity 0.8.x**
* **Remix IDE**
* **MetaMask (Injected Provider)**
* **Sepolia Testnet (optional)**

---

### 📚 Learning Goals

✅ Understand token state management (`mapping`, `totalSupply`)
✅ Practice using `modifiers` and `custom errors`
✅ Learn event logging for blockchain transactions
✅ Gain confidence deploying contracts on Remix and testnets

---

### 🔒 License

MIT License
