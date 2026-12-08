# SAP and Claude guides by Roman Korim

Four free step-by-step guides from my videos. Each one is a build I did myself on SAP's IDES demo system, with the prompts, the errors I hit and what I would not do on a company system.

| # | Guide | What you get | PDF |
|---|---|---|---|
| 01 | **Your own SAP ECC IDES sandbox on AWS** | From an empty AWS account to the first SAP GUI logon in client 800, in eleven parts. With the pitfalls I hit and what it cost me. (15 pages · October 2026) | [Download](guides/01-sap-ecc-ides-sandbox-on-aws.pdf) |
| 02 | **Connect Claude agents to the sandbox** | Claude Desktop with four agents (finance, purchasing, production, controlling) that read your SAP ECC sandbox and answer in plain language. (4 pages · v3.0, 11 November 2026) | [Download](guides/02-connect-claude-agents-to-sap-ecc.pdf) |
| 03 | **Build a finance report with Claude** | One page with annual results, P&L, balance sheet, profitability and cost centers of the demo company, read from SAP once and checked before it is shown. (7 pages · v2.0, 12 November 2026) | [Download](guides/03-finance-report-from-sap-ecc.pdf) |
| 04 | **Run a product cost roll-up with a Claude agent** | The agent creates a costing run, sorts the error messages by cause, asks before it changes data and releases the new standard prices. Six steps with seven prompts. (9 pages · v2.0, 9 December 2026) | [Download](guides/04-product-costing-agent-in-sap-ecc.pdf) |

The guides build on each other. Guide 1 gives you the sandbox, guide 2 connects Claude, guides 3 and 4 are what you can do with it.

## Code and prompts

- [`code/Z_AI_CK_RUN.abap`](code/Z_AI_CK_RUN.abap): the function module from guide 4 that creates a costing run and starts its steps as background jobs. Its code refuses any system other than ABA, client 800, plant 1000 and run names that start with ZAI.
- [`prompts/04-product-costing-agent.md`](prompts/04-product-costing-agent.md): the seven prompts of guide 4 as plain text.

## Before you use any of this

- Everything here was done in a personal sandbox with SAP's fictional IDES demo data.
- Read the last section of each guide before you think about a company system.
- Questions and corrections: [Roman Korim on LinkedIn](https://www.linkedin.com/in/romankorim).

## Notice

SAP, SAP ECC, SAP GUI and the other SAP products named here are trademarks or registered trademarks of SAP SE. Claude is a trademark of Anthropic. AWS is a trademark of Amazon.com, Inc. or its affiliates. This is a personal learning project. It is not affiliated with, sponsored or endorsed by SAP, Anthropic or Amazon Web Services. The guides and the code come without warranty; you use them at your own risk.

Guides © 2026 Roman Korim, free to share unchanged with credit. Code under the MIT licence, see [LICENSE](LICENSE).
