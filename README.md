# SAP and Claude guides by Roman Korim

Free step-by-step guides from my videos. Two setup guides that you do once, and one guide for each thing I built. Each guide shows how it works first and then how to set it up yourself, step by step. Every one comes from a build I did myself on a practice system, with the prompts, the errors I hit and what I would not do on a company system.

```
Guide 1: get your own SAP sandbox  ->  Guide 2: connect Claude to it  ->  build the costing agent or the finance report
```

## Part 1: set up once (`setup/`)

The costing agent and the finance report in part 2 run on this setup.

| Guide | What you get | PDF |
|---|---|---|
| **Guide 1. Your own SAP ECC IDES sandbox on AWS** | From an empty AWS account to the first SAP GUI logon in client 800, in eleven parts. With the pitfalls I hit and what it cost me. 24 pages, v2.0, 10 December 2026. Skip it if you already have an SAP sandbox of your own. | [Download](setup/guide-1-sap-ecc-ides-sandbox-on-aws.pdf) |
| **Guide 2. Connect Claude to the sandbox** | Claude Desktop with four agents (finance, purchasing, production, controlling) that read your SAP ECC sandbox and answer in plain language. Seven steps and one prompt. 15 pages, v4.0, 10 December 2026. Needs the sandbox from guide 1. | [Download](setup/guide-2-connect-claude-to-sap-ecc.pdf) |

## Part 2: then build one of these (`builds/`)

The configuration agent stands on its own, and you can try half of it without SAP. The costing agent and the finance report need guides 1 and 2. Take them in any order.

| Build | What you get | Files |
|---|---|---|
| **Configuration agent** | How I built the agent from my video, which sets up a new company in SAP S/4HANA: the connection to SAP, the MCP server with its 15 tools, the recipes, the locks and what went wrong. Then a version you can set up yourself in ten steps, where you type and save. With a small MCP server and practice lists to try without SAP. 52 pages, v3.0, 25 December 2026. | [Guide (PDF)](builds/configuration-agent/configuration-agent-guide.pdf) · [starter folder](builds/configuration-agent/configuration-agent.zip) · [prompts](builds/configuration-agent/prompts.txt) · [activities](builds/configuration-agent/activities.csv) |
| **Product costing agent** | How to build an agent that runs a product cost roll-up: what runs where, what you install in SAP, the rules the agent follows and the prompts to start from. Nine setup steps, with my own run as the example at the end. From my video "Product Costing Agent in SAP". 23 pages, v4.0, 10 December 2026. | [Guide (PDF)](builds/product-costing-agent/product-costing-agent-guide.pdf) · [prompts](builds/product-costing-agent/prompts.txt) · [Z_AI_CK_RUN.abap](builds/product-costing-agent/Z_AI_CK_RUN.abap) |
| **Finance report** | How to build one page with annual results, P&L, balance sheet, profitability and cost centers of the demo company: seven steps, three prompts and what is inside. Claude reads SAP once, checks the data and writes nothing back. 18 pages, v3.0, 10 December 2026. | [Guide (PDF)](builds/finance-report/finance-report-guide.pdf) |

`Z_AI_CK_RUN.abap` is the function module from setup step 6 of the costing guide. It creates a costing run and starts its steps as background jobs. Its code refuses any system other than ABA, client 800, plant 1000 and run names that start with ZAI.

## Before you use any of this

- Everything here was done in personal sandboxes with demo data: SAP's IDES system for the costing agent and the finance report, an S/4HANA trial for the configuration agent.
- Read the last section of each guide before you think about a company system.
- The costing agent asks before it writes because I instructed it to. SAP does not enforce that approval, so keep this build in a sandbox.
- Questions and corrections: [Roman Korim on LinkedIn](https://www.linkedin.com/in/romankorim). The videos are on [my YouTube channel](https://www.youtube.com/@RomanKorim?sub_confirmation=1).

## Notice

SAP, SAP ECC, SAP S/4HANA, SAP GUI and the other SAP products named here are trademarks or registered trademarks of SAP SE. Claude is a trademark of Anthropic. AWS is a trademark of Amazon.com, Inc. or its affiliates. This is a personal learning project. It is not affiliated with, sponsored or endorsed by SAP, Anthropic or Amazon Web Services. The guides and the code come without warranty; you use them at your own risk.

Guides © 2026 Roman Korim, free to share unchanged with credit. Code under the MIT licence, see [LICENSE](LICENSE).
