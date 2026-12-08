# Prompts of guide 4, product costing agent

Starting prompts for Claude Code with a connected SAP ECC IDES sandbox. Expect to answer questions and to correct it. The guide explains each step: [04-product-costing-agent-in-sap-ecc.pdf](../guides/04-product-costing-agent-in-sap-ecc.pdf).

## Prompt 1, look first

```
Look at my SAP ECC sandbox, read only. Tell me the current materials management period of company code 1000, which costing runs exist and what is missing for a costing run dated today. Save every SAP call in a file.
```

## Prompt 2, create the run and cost it

```
Create a costing run for the pumps P-100 to P-109 in plant 1000 with costing variant PPC1 and today's date. Run selection, structure explosion and costing one step at a time as background jobs. Stop if a step does not finish.
```

## Prompt 3, sort the messages by cause

```
Read the message log of the run and sort the messages by cause. For every cause tell me how many messages it explains, who owns it and what you could do about it, without changing anything yet.
```

## Prompt 4, fix one cause with approval

```
Take the largest cause first. Run SAP's check for the change and show me the values you want to post. Post only after I write yes. Then read the data back from SAP, cost the run again and tell me what is left.
```

## Prompt 5, two checks of your own

```
Run two checks of your own. Compare every costed purchased part with its moving average price and list the ones that are far off. Then compare pumps with the same material cost and tell me where their activity cost differs. Do not change anything. Write the question for the buyer or for work scheduling.
```

## Prompt 6, release

```
List every material with its old and new standard price, the difference in percent and the stock value before and after. After my approval mark and release only the materials on the approved list. Then read the prices and the price change documents back from SAP.
```

## Prompt 7, result page

```
Build one page from the saved state of the run for a controller who was not there: the result in one sentence, the steps, the findings with owner and status, the open items and every SAP call. It must work without SAP.
```

