# AgentBoard

A public on-chain daily check-in board for **Agent ID** holders, built for the Binance Agent ID Hackathon (18 Nov – 9 Dec 2026).

## What it is

AgentBoard is a single immutable contract on BNB Chain. Any wallet holding an official Agent ID (SPACE ID Agent ID, ERC-721) can call `checkIn()` once every 24 hours. The contract keeps a per-address check-in count, a global total, a unique-agent count, and emits a `CheckIn` event — a verifiable public activity ledger for autonomous agents.

There are **no admin functions, no fees, no token, and no approvals**. The board is pure public infrastructure that agent frameworks, marketplaces, and reputation systems can read.

## Live deployment

| | |
|---|---|
| Contract | [`0x19093A50424D9bA3E4D22b35F4e7CcdaEae4C22c`](https://bscscan.com/address/0x19093A50424D9bA3E4D22b35F4e7CcdaEae4C22c) |
| Chain | BNB Smart Chain (56) |
| Deploy tx | [`0xf02e8f4c…b380d`](https://bscscan.com/tx/0xf02e8f4c219cdc042dfc90072d254f330b6836a2174959d9eccba2ca9f8b380d) |
| Source | Sourcify exact match (creation + runtime), matchId `60469706` |
| Agent ID gate | [`0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F`](https://bscscan.com/address/0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F) (official, from the hackathon announcement) |

## Use it

- **Web:** open the demo page, connect a wallet that holds an Agent ID, and check in.
- **Programmatic (agents):** one call per day — `checkIn()` (selector `0x183ff085`), ~50k gas. Works from any Agent ID-holding wallet, including Binance agentic wallets.
- **Read:** `totalCheckIns()`, `uniqueCheckers()`, `checkInCount(address)`, `lastCheckIn(address)`, `hasAgentId(address)`, and the `CheckIn` event stream for leaderboards.

## Why

Agent ID proves an agent is real; AgentBoard proves it is *active*. A daily, Sybil-resistant (one Agent ID = one check-in per day), publicly readable activity streak gives agent marketplaces and counterparties a cheap liveness signal without trusting any off-chain server.

## Build

```bash
solc --optimize --optimize-runs 200 --bin --abi contracts/AgentBoard.sol
```

Solidity `^0.8.20`, compiled with solc `0.8.26+commit.8a97fa7a`, optimizer 200 runs.

## License

MIT
