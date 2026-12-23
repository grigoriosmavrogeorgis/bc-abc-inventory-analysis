---
title: "ABC Inventory Analysis"
subtitle: "2. User Guide"
version: "2.0.0.0"
date: "2026-12-14"
---

# ABC Inventory Analysis: User Guide

This guide is for inventory planners, buyers and warehouse managers who classify items and use the classes. Installation, permissions and setup fields are in the Admin Guide.

## 1. What the classes mean

Items are ranked by value, highest first. The app adds up each item's share of the total. The class depends on where the running total (the cumulative share) falls:

| Class | Cumulative share | Default meaning |
|---|---|---|
| A | up to the A threshold | The few items that make most of the value (up to 80 %) |
| B | above A, up to the B threshold | Medium (up to 95 %) |
| C | above the B threshold | The long tail |
| D (No/Low) | no value in the period | Items without activity, if the setup allows it |

The thresholds are shares of value, not shares of items. A single item with 85 % of the value is class B when the A threshold is 80 %, because its own share takes the running total past the threshold.

## 2. Finding your way

Use **Tell Me** (Alt+Q) to search for:

| Search for | Opens |
|---|---|
| ABC Inventory Worksheet | The worksheet |
| ABC History | Applied runs |
| ABC Inventory Analysis Setup | Thresholds, periods, counting policy, job queue |
| ABC Counting Policies | Counting policies |
| the report names (section 6) | The reports |

The Business Manager, Order Processor and Warehouse Basic role centres also have an **ABC Inventory** group with the worksheet, setup and history, and ABC reports under **Reporting**.

## 3. Choosing a model

| Model | Use it when | Value used |
|---|---|---|
| Revenue | Demand is driven by sales | Sales amount (actual) of sales entries |
| Gross Profit | You want to find the profit drivers | Sales amount minus cost, on sales only |
| Value / COGS | You care about cost of goods sold | Outbound cost on sales, consumption and negative adjustments |
| Usage Value (Qty x Cost) | You want to see where working capital goes | Net cost of sales, consumption and negative adjustments; returns reduce it |
| GMROII | Working capital is tight | Margin in the period divided by current stock quantity times unit cost, as a percentage |
| Pick Frequency | You plan warehouse slotting | Number of sales and consumption ledger entries |

The result of GMROII is zero for an item with no stock or a zero unit cost. Pick Frequency counts transactions, not units.

## 4. Calculating and applying classes

1. Open **ABC Inventory Worksheet**.
2. Choose **Calculate...**. In the dialog pick the **ABC Model**. The **Start Date** and **End Date** are filled from the period set for that model (work date back by the number of days in setup); change them if you want another period. The start date must not be after the end date.
3. The worksheet lists every item with its **Value**, **Value %**, **Cum. %** and **Class**, highest value first. The **Statistics** factbox shows the item count, amount and shares per class. The group **Last Calculation** shows the model and dates of the current preview.
4. Choose **Export to Excel** to take the preview and statistics to a workbook.
5. When you are satisfied, choose **Apply to Items/SKUs** and confirm. The app:
   - writes the class and the calculation time for that model to each item and each of its stockkeeping units;
   - sets the counting period code, if the counting policy is switched on (section 7);
   - stores the run in **ABC History**.
6. A message reports how many items were updated.

Good to know:

- Calculating changes nothing. Only Apply writes to items. Calculate again, or close the page, to throw a preview away.
- Applying a run changes the classes of one model only; the other models keep theirs.
- Items with **ABC Manual Override** are listed in the history but their classes are not changed. They are not counted in the number of updated items.
- Items without value in the period become class D when the setup has **Class Zero Consumption as D**; otherwise they are left out of the preview, and their old class stays.
- An item with a negative value in the period (for example a loss on sales) is treated as zero.
- Blocked items and items with **Exclude from ABC** are never listed. Service and non-inventory items are skipped when the setup has **Exclude Non-Inventory Items**.
- If the preview is empty, **Apply** shows the message "There are no preview lines. Choose Calculate first."

## 5. Item and stockkeeping unit cards

- **Item Card > ABC Classification** shows the class and the "last calculated" time for each of the six models, and two fields you can change:
  - **Exclude from ABC**: the item is left out of all analyses.
  - **ABC Manual Override**: applying a run does not change this item's classes. The class fields are not editable on the card; to keep a class you want, switch the override on before the next apply.
- The **Item List** shows the classes of Revenue, Gross Profit, Value/COGS and Usage Value. The GMROII and Pick Frequency columns are hidden; add them with **Personalize**.
- The **Stockkeeping Unit Card > ABC Classification** shows the six classes, and the "last calculated" time for Revenue, Gross Profit and COGS.

## 6. Reports

Run them from Tell Me or the role centre. On the request pages, a blank start date uses the period of the model from setup (the Revenue period for the Comparison report), and a blank end date uses the work date.

| Report | Options | What you get |
|---|---|---|
| ABC Inventory Analysis | Model, start and end date | The ranked list, as in the worksheet |
| ABC Class Distribution Report | Model, dates, filters on item no. and item category | Per class: item count, value, share of value and share of items |
| ABC Detail by Class Report | Model, class filter, dates, filters on item no., item category, general product posting group | Items with their applied class, value, value %, cumulative % and the time of the last calculation. Items without value are not listed. |
| ABC Multi-Model Comparison | Dates, same item filters | The class of each item in all six models, the six values, and an indicator: Consistent, Minor Variance, Inconsistent, or n/a (fewer than two models applied). Items without value in any model are left out. |
| ABC Item Movement Report | Model, **Compare to Date** (required); item filters; the value uses the model's period from setup | Items whose applied class today differs from the class in the last run of that model on or before the date. Shows previous class, current class and the current value. |
| ABC Exception Report | Outdated threshold in days (default 90), inventory value threshold (default 10,000), item filters | Items never classified, with an outdated classification, with classes more than one step apart, with class C in Revenue but stock value above the threshold, or without entries in the Revenue period |

The Class Distribution and Detail by Class reports use the classes that are on the items now, and the value of a fresh calculation for the dates you enter. Items that have no class for the model yet (never applied) are not counted. Run **Apply** first if the classes should match the period you report on.

## 7. Counting policy and physical inventory

Your administrator can map classes to counting periods, so that class A items are counted monthly and class C items yearly. When this is switched on, **Apply** also sets the **Phys Invt Counting Period Code** on the item (and on its stockkeeping units, if set). Business Central then proposes the items for counting in the physical inventory journal when they are due, as usual.

Use one model for counting. If two models have periods for class A, the model applied last wins.

## 8. ABC History

Open **ABC History**. Each line is one applied run: entry number, model, start and end date, number of items, total amount, user and time.

- **Open** shows the run: the per-class amount, count and share, and every item line with its class, value, value % and cumulative %.
- **Export Lines to Excel** exports the lines of that run.
- Administrators can delete a run (its lines go with it). Deleting history does not change item classes.

## 9. Common questions

| Question | Answer |
|---|---|
| The worksheet shows no lines or few lines | Check the dates: the period needs posted value entries of type Sale, Consumption or Negative Adjustment (for Pick Frequency, sales or consumption item ledger entries). Check also **Exclude from ABC**, blocked items, and the setup fields **Exclude Non-Inventory Items** and **Class Zero Consumption as D**. |
| Almost everything is class C | The thresholds are shares of value. If a few items hold nearly all the value, lower the thresholds or review the data. |
| An item keeps its old class | **ABC Manual Override** is on, or the item was not in the preview (no value and class D switched off). |
| The counting period did not change | The counting policy is not switched on, the policy line for that model and class has no period, or the classes were only calculated and not applied. |
| Can I undo an apply? | Not automatically. History holds the earlier classes: recalculate with the earlier dates and apply again, or use Manual Override and set the class by hand. |

## 10. Messages

| Message | What to do |
|---|---|
| There are no preview lines. Choose Calculate first. | Calculate before Apply or Export to Excel. |
| Start Date must not be after End Date. | Correct the dates in the calculation dialog. |
| Please specify a comparison date. | Enter **Compare to Date** in the Item Movement report. |
| There are no lines to export. | The history run has no lines. |
