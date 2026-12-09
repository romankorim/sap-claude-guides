# SAP and Claude guides by Roman Korim

Free step-by-step guides from my videos. Two setup guides that you do once, and one guide for each thing I built on that setup. Every guide is a build I did myself on SAP's IDES demo system, with the prompts, the errors I hit and what I would not do on a company system.

```
Guide 1: get your own SAP sandbox  ->  Guide 2: connect Claude to it  ->  build the costing agent or the finance report
```

## Part 1: set up once (`setup/`)

Both builds in part 2 run on this setup.

| Guide | What you get | PDF |
|---|---|---|
| **Guide 1. Your own SAP ECC IDES sandbox on AWS** | From an empty AWS account to the first SAP GUI logon in client 800, in eleven parts. With the pitfalls I hit and what it cost me. 15 pages, October 2026. Skip it if you already have an SAP sandbox of your own. | [Download](setup/guide-1-sap-ecc-ides-sandbox-on-aws.pdf) |
| **Guide 2. Connect Claude to the sandbox** | Claude Desktop with four agents (finance, purchasing, production, controlling) that read your SAP ECC sandbox and answer in plain language. 4 pages, v3.0, 11 November 2026. Needs the sandbox from guide 1. | [Download](setup/guide-2-connect-claude-to-sap-ecc.pdf) |

## Part 2: then build one of these (`builds/`)

Each build needs guides 1 and 2. The two builds do not depend on each other, so take them in any order.

| Build | What you get | Files |
|---|---|---|
| **Product costing agent** | The agent creates a costing run, sorts the error messages by cause, asks before it changes planning data, master data or prices, and releases the new standard prices. Six steps with seven prompts. From my video "Product Costing Agent in SAP". 9 pages, v2.0, 9 December 2026. | [Guide (PDF)](builds/product-costing-agent/product-costing-agent-guide.pdf) · [prompts](builds/product-costing-agent/prompts.txt) · [Z_AI_CK_RUN.abap](builds/product-costing-agent/Z_AI_CK_RUN.abap) |
| **Finance report** | One page with annual results, P&L, balance sheet, profitability and cost centers of the demo company, read from SAP once and checked before it is shown (the ledger sums to zero and the balance sheet balances). Claude only reads here and writes nothing back to SAP. 7 pages, v2.0, 12 November 2026. | [Guide (PDF)](builds/finance-report/finance-report-guide.pdf) |

`Z_AI_CK_RUN.abap` is the function module from step 2 of the costing guide. It creates a costing run and starts its steps as background jobs. Its code refuses any system other than ABA, client 800, plant 1000 and run names that start with ZAI.

## Before you use any of this

- Everything here was done in a personal sandbox with SAP's fictional IDES demo data.
- Read the last section of each guide before you think about a company system.
- The costing agent asks before it writes because I instructed it to. SAP does not enforce that approval, so keep this build in a sandbox.
- Questions and corrections: [Roman Korim on LinkedIn](https://www.linkedin.com/in/romankorim).

## Notice

SAP, SAP ECC, SAP GUI and the other SAP products named here are trademarks or registered trademarks of SAP SE. Claude is a trademark of Anthropic. AWS is a trademark of Amazon.com, Inc. or its affiliates. This is a personal learning project. It is not affiliated with, sponsored or endorsed by SAP, Anthropic or Amazon Web Services. The guides and the code come without warranty; you use them at your own risk.

Guides © 2026 Roman Korim, free to share unchanged with credit. Code under the MIT licence, see [LICENSE](LICENSE).
