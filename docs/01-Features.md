---
title: "ABC Inventory Analysis"
subtitle: "1. Features"
version: "2.0.0.0"
date: "2026-12-14"
---

# ABC Inventory Analysis: Features

| | |
|---|---|
| Publisher | GMSOFT Limited |
| Version | 2.0.0.0 |
| Price | Free, no item limit, no plans |
| Platform | Microsoft Dynamics 365 Business Central online, version 29.0 (2026 release wave 2) or later |
| Dependencies | None |
| Languages | English (US, UK), German, French, Spanish, Italian, Greek, Dutch |

ABC Inventory Analysis ranks your items by value and sorts them into classes A, B and C (and D for items without activity). You choose one of six models, look at a preview in a worksheet, and only then write the classes to the items and stockkeeping units. The classes can drive physical inventory counting: class A items are counted more often than class C items.

The app is built in AL on standard Business Central. It reads item ledger and value entries, calls no external service, and keeps all data in your Business Central environment.

## 1. Six ranking models

| Model | Items are ranked by |
|---|---|
| Revenue | Net sales amount |
| Gross Profit | Sales amount minus cost on sales |
| Value / COGS | Cost of goods sold: outbound cost on sales, consumption and negative adjustments |
| Usage Value (Qty x Cost) | Net cost of everything that left stock; returns reduce it |
| GMROII | Margin in the period divided by the current inventory value |
| Pick Frequency | Number of sales and consumption ledger entries, not value; useful for warehouse slotting |

Each model has its own A threshold, B threshold and look-back period (in days). Defaults: A up to 80 %, B up to 95 %, 365 days.

## 2. Worksheet: preview, then apply

| Feature | What it does |
|---|---|
| Preview | **Calculate** builds a ranked list for one model and period. Nothing is written to items until you apply. |
| Value share and cumulative share | Each line shows its share of the total and the cumulative share that decides the class. |
| Statistics | A factbox shows item count, amount and shares per class. |
| Export to Excel | The preview and the statistics go to one workbook (sheets Preview and Statistics). |
| Apply to Items/SKUs | Writes the classes to items and stockkeeping units, stamps the time, and records the run in history. |

## 3. Item and stockkeeping unit fields

- One class and one "last calculated" time per model on the Item and the Stockkeeping Unit.
- The Item Card and Stockkeeping Unit Card get an **ABC Classification** group; the Item List shows the classes.
- **Exclude from ABC** removes an item from every analysis.
- **ABC Manual Override** protects an item: applying a run does not change its classes.
- Class **D (No/Low)** is given to items without value in the period, if you switch it on. Blocked items are always skipped; service and non-inventory items are skipped by default.

## 4. Counting policies

| Feature | What it does |
|---|---|
| Counting policy | Maps each model and class to a physical inventory counting period (24 lines: 6 models x classes A to D). |
| Automatic update | When classes are applied, the app sets the counting period code on the item, and optionally on its stockkeeping units. |
| Several policies | Keep more than one policy and choose the active one in setup. |

## 5. History

Every applied run is stored with its model, period, user, time, total amount, and one line per item (class, value, value %, cumulative %). The history card shows the amount and count per class and exports the lines to Excel. Old runs can be deleted by an administrator.

## 6. Reports

| Report | Shows |
|---|---|
| ABC Inventory Analysis | The ranked list for a model and period, as in the worksheet. |
| ABC Class Distribution Report | Items, value and shares per class (classes as applied to the items), with item and category filters. |
| ABC Detail by Class Report | Items with their applied class, value, value share and cumulative share; one class or all. |
| ABC Multi-Model Comparison | The class of each item in all six models, with a consistency indicator. |
| ABC Item Movement Report | Items whose class changed since a date you choose, from history. |
| ABC Exception Report | Items never classified, outdated, inconsistent between models, high stock with class C, or without activity. |

## 7. Automation

**Create/Enable Job Queue** sets up one daily job that recalculates and applies all six models, each with its own period. It can be switched off with **Enabled** in setup.

## 8. Quality and privacy

- Two permission sets: Administrator and User.
- No licence checks and no entitlements: the app is free.
- Telemetry goes to the publisher's Application Insights and holds counts, model names and versions only. It holds no item numbers, amounts or user names.
- Free to use under the GMSOFT End-User Licence Agreement (https://gmsoftdynamics.com/eula/). Not open source.

## 9. Licensing

Free of charge, for every user and every number of items. There are no plans and no trial period. It is provided without a support contract; support is by email, telephone or contact form on the product page.

## What's new in 2.0.0.0

- New app ID for AppSource (it installs side by side with 1.29.x and does not upgrade it); object IDs 73569775-73569800.
- Business Central 29.
- Same functionality as 1.29.3.0.
