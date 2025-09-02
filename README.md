# StarkNet Counter (Cairo 1)

A minimal, production-clean **Cairo 1** smart contract that stores a counter value on **StarkNet**.  
Perfect as a first repo to showcase on your GitHub profile.

## ✨ Features
- Cairo 1 with `scarb`
- Simple `get`, `inc`, and owner-only `set`
- Events for `Incremented` and `ValueSet`
- MIT License

## 🛠️ Quick Start

1) **Install** (if you haven't yet)
- Scarb (Cairo package manager)
- Starkli or Starknet Foundry (snforge/sncast) — either is fine

2) **Build**
```bash
scarb build
```

3) **Declare & Deploy** (example using `starkli`)
```bash
# declare sierra class
starkli declare ./target/dev/starknet_counter_counter.sierra.json

# deploy with constructor args: <owner_address> <initial_value>
starkli deploy <CLASS_HASH_FROM_DECLARE> <YOUR_CONTRACT_ADDRESS_AS_OWNER> 0_u128
```

4) **Interact**
```bash
# read
starkli call <CONTRACT_ADDRESS> get

# increment by 5
starkli invoke <CONTRACT_ADDRESS> inc 5_u128

# set (owner-only)
starkli invoke <CONTRACT_ADDRESS> set 42_u128
```

> Note: Commands and paths may differ slightly across tool versions. If something changes, check the latest tool docs.

---

## 🇹🇷 Özet (Turkish)
Bu repo, **Cairo 1** ile yazılmış basit bir **StarkNet sayaç sözleşmesi** içerir.  
GitHub profilinde sergilemek için ideal, temiz bir başlangıç projesidir.

### Kurulum
- Scarb ve StarkNet araçlarını (starkli veya Foundry) kurun.

### Derleme
```bash
scarb build
```

### Deploy (örnek `starkli` ile)
```bash
starkli declare ./target/dev/starknet_counter_counter.sierra.json
starkli deploy <CLASS_HASH> <OWNER_ADDRESS> 0_u128
```

### Etkileşim
```bash
starkli call <CONTRACT_ADDRESS> get
starkli invoke <CONTRACT_ADDRESS> inc 5_u128
starkli invoke <CONTRACT_ADDRESS> set 42_u128
```

---

## 📦 Project Structure
```
cairo-starknet-counter/
├─ Scarb.toml
└─ src/
   └─ lib.cairo
```

## 📝 License
MIT
