---
title: "ABC Inventory Analysis"
subtitle: "5. Demo User Guide"
version: "2.0.0.0"
date: "2026-12-14"
---

# ABC Inventory Analysis: Demo User Guide

This guide is for consultants, sales engineers and trial users who want to show or try ABC Inventory Analysis. It explains how to prepare a demo company and gives a 15-minute demo script.

## 1. Where to run the demo

- A Business Central **sandbox** or a trial company, version 29.0 or later, with ABC Inventory Analysis installed from AppSource. The app is free, so no licence or trial is needed.
- The **CRONUS** demo company works well: it has items with posted sales and purchase entries, and the app reads them as they are.
- Your user needs the permission set **ABC Inventory - Administrator** and standard inventory permissions (read and modify items, read ledger and value entries).
- The classes depend on posted entries in the analysis period. The period is counted back from the **work date**. If the worksheet is empty, set the work date close to the last posted entries (**My Settings**), or enter start and end dates that cover them in the calculation dialog.

## 2. Demo data

### 2.1 What the demo data app does

The separate app **ABC Inventory Analysis Demo Data** (2.0.0.0, depends on the app) is installed in a sandbox. In every company it schedules one background task (codeunit `GSO ABC Demo Data`) that fills in only what is empty:

| Step | What it creates |
|---|---|
| Setup | Switches on **Class Zero Consumption as D**, **Update Phys. Invt. Counting Codes** and **Update SKU Counting Codes**. Skipped if the setup has been used already (Last Run is set). |
| Counting periods | `ABC-M` "ABC class A - monthly count" (12 a year), `ABC-Q` "ABC class B - quarterly count" (4), `ABC-Y` "ABC class C and D - yearly count" (1), if they do not exist |
| Counting policy | In the policy named in setup (DEFAULT), every line without a period gets one: class A `ABC-M`, class B `ABC-Q`, class C and D `ABC-Y`, for all six models |
| First run | A Revenue calculation for the default period, applied to items and stockkeeping units, so the history, item cards and reports show data. Skipped if a Revenue run exists. |

The demo app creates no items, customers or entries of its own: it uses the data of the company. It never overwrites existing setup, mappings or history.

### 2.2 Without the demo data app

Prepare the same state by hand:

1. Open **ABC Inventory Analysis Setup**. Switch on **Update Phys. Invt. Counting Codes** and **Update SKU Counting Codes**.
2. Open **Phys. Invt. Counting Periods** and create three periods, for example MONTHLY (12 counts a year), QUARTERLY (4) and YEARLY (1).
3. In setup choose **Counting Policy** and enter the periods per class on the Revenue lines: A monthly, B quarterly, C and D yearly.
4. Do the first run of the demo script (steps 2 to 4) before the audience arrives.

### 2.3 Check before the demo

- Open the **Item List** and confirm that items show a class in the ABC columns.
- Open **ABC History** and confirm there is at least one run.
- Check **Last Run** in setup.

## 3. Demo script (about 15 minutes)

| # | Show | Steps | Message to the audience |
|---|---|---|---|
| 1 | Setup | Open **ABC Inventory Analysis Setup**. Show the six model groups: A 80 %, B 95 %, 365 days each, and the counting policy group. | One page controls all six models. |
| 2 | Calculate | Open **ABC Inventory Worksheet**, choose **Calculate...**, model **Revenue**, accept the dates. | The period comes from setup; you can change it per run. |
| 3 | Read the preview | Show the lines: Value, Value %, Cum. %, Class, and the **Statistics** factbox. Point out that a few items make most of the value. | Class A is a small share of items and most of the value. |
| 4 | Export | Choose **Export to Excel**: the Preview and Statistics sheets. | Take it to Excel for review. Nothing is written yet. |
| 5 | Compare models | **Calculate...** again with **Gross Profit**, then **Pick Frequency**. | Different models give different A items. A cheap item picked all day is A for picks and C for revenue. |
| 6 | Apply | Back on Revenue, **Calculate...**, then **Apply to Items/SKUs** and confirm. | Only now are items and stockkeeping units updated. |
| 7 | Item card | Open an item that is class A: **ABC Classification** group with the class and the time of the last calculation. Show **Exclude from ABC** and **ABC Manual Override**. | An item you do not want classified can be excluded or protected. |
| 8 | Counting | On the same item card, find **Phys Invt Counting Period Code**: it was set from the class (`ABC-M` for class A). Open **ABC Counting Policies** and show the lines. | Class A is counted monthly, class C yearly, with no manual work. |
| 9 | History | Open **ABC History**, open the run: amount and count per class, item lines, **Export Lines to Excel**. | Every run is kept, so changes can be traced. |
| 10 | Reports | Run **ABC Class Distribution Report** (Revenue), then **ABC Multi-Model Comparison**, then **ABC Exception Report**. | The reports show the picture across models and what needs attention. |
| 11 | Movement | Apply a second run with other dates or another threshold, then run **ABC Item Movement Report** with **Compare to Date** set to the first run's date. | See which items moved between classes. |
| 12 | Automation | In setup choose **Create/Enable Job Queue**. Show the entry in **Job Queue Entries**: daily, codeunit GSO ABC Analysis Job. | Classes stay current without anyone clicking. |

Tips:

- For step 11, change a threshold first (for example Revenue A to 70 %) so that some items move. Use **Reset Thresholds to Defaults** afterwards.
- Applying the same model twice on the same day gives two history entries; the movement report compares with the last run on or before the date you enter.
- Do not run step 12 in a shared sandbox you do not own: the job recalculates all six models every day.

## 4. Resetting after a demo

- Delete the demo runs in **ABC History** (administrator). This does not change the classes on items.
- Classes on items are overwritten by the next apply. There is no action that clears them; for a clean start use a fresh sandbox or a copy of the company.
- Switch **ABC Manual Override** and **Exclude from ABC** off again on any item you changed.
- Run **Reset Thresholds to Defaults** if you changed thresholds.
- Disable or delete the job queue entry if you created one.
- Counting period codes already written to items stay; change them on the items if needed.

## 5. Tips

- Keep the worksheet on the Revenue model for the first half of the demo; it is the easiest to explain.
- If the counting period code did not change in step 8, check that the policy line for that model and class has a period and that **Update Phys. Invt. Counting Codes** is on.
- The app reads posted entries only: it does not need extra master data for a demo.
