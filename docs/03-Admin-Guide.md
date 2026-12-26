---
title: "ABC Inventory Analysis"
subtitle: "3. Admin Guide"
version: "2.0.0.0"
date: "2026-12-14"
---

# ABC Inventory Analysis: Admin Guide

This guide is for the Business Central administrator or partner who installs and configures the app. Day-to-day use is in the User Guide.

## 1. Requirements

| Item | Requirement |
|---|---|
| Business Central | Online, version 29.0 (2026 release wave 2) or later |
| Dependencies | None |
| Data | Posted item ledger and value entries. Without sales, consumption or negative adjustments in the analysis period, every item is class D or left out. |
| Counting (optional) | Physical inventory counting periods, if classes should drive counting |
| Job queue (optional) | An active job queue scheduler, for the daily recalculation |

## 2. Installation

1. In Business Central, open **Extension Marketplace** (or AppSource) and find **ABC Inventory Analysis** by GMSOFT Limited.
2. Choose **Get it now** and install it in the environment.
3. On install, the app runs its setup silently in every company: it creates the setup record with the defaults and the counting policy **DEFAULT** (24 lines, one per model and class A to D, all without a counting period). It also logs telemetry event ABC-0001.
4. Assign the permission sets (section 3).

There is nothing to licence and nothing to buy: the app is free.

## 3. Licensing and permission sets

The app has no plans, no licence check and no entitlements. Every user who can use Business Central can use it, once a permission set is assigned.

| Permission set | For | Grants |
|---|---|---|
| **ABC Inventory - Administrator** (`GSO ABC ADMIN`) | Administrators | Read, insert, modify and delete on setup, counting policies, history and the buffer tables; execute on all pages, reports and codeunits, including the job queue helper |
| **ABC Inventory - User** (`GSO ABC USER`) | Planners, buyers, warehouse managers | Read and modify setup; read counting policies; read, insert and modify history headers, read and insert history lines; execute on pages, reports and the calculation codeunits. No delete on history, and no access to **Create/Enable Job Queue**. |

Users also need standard Business Central permissions that the app does not grant: read on items, stockkeeping units, item ledger entries and value entries, read on physical inventory counting periods, and modify on items and stockkeeping units for the person who applies classes. Reports and the worksheet read posted entries, so a user without those rights gets a permission error.

Assign the sets in **Users** or through a security group.

## 4. ABC Inventory Analysis Setup

Open **ABC Inventory Analysis Setup** (Tell Me). The page creates the record on first open for a user who can write to it.

### 4.1 General

| Field | Default | Use |
|---|---|---|
| Enabled | On | Switches the scheduled recalculation on or off. Calculations started from the worksheet are always available. |
| Class Zero Consumption as D | On | Items without value in the period become class D. When off, they are left out of the preview and keep their previous class. |
| Exclude Non-Inventory Items | On | Items of type Service and Non-Inventory are skipped. |
| Last Run | blank | When classes were last applied (worksheet or job). Read-only. |
| Installed Version | version | The app version that created or last upgraded the setup. Read-only. |

### 4.2 Models: thresholds and periods

Each of the six model groups has three fields:

| Model group | A threshold | B threshold | Period |
|---|---|---|---|
| Revenue ABC Model | Revenue A Threshold % | Revenue B Threshold % | Revenue Period (Days) |
| Gross Profit ABC Model | Gross Profit A Threshold % | Gross Profit B Threshold % | Gross Profit Period (Days) |
| COGS ABC Model (Value / COGS) | COGS A Threshold % | COGS B Threshold % | COGS Period (Days) |
| Usage Value ABC Model (Qty x Cost) | Usage Value A Threshold % | Usage Value B Threshold % | Usage Value Period (Days) |
| GMROII ABC Model | GMROII A Threshold % | GMROII B Threshold % | GMROII Period (Days) |
| Pick-Frequency ABC Model | Pick Frequency A Threshold % | Pick Frequency B Threshold % | Pick Frequency Period (Days) |

- Thresholds are cumulative shares of value between 0 and 100. Defaults: A 80, B 95. Items up to A are class A, up to B class B, the rest class C.
- The period is the number of days back from the **work date**; minimum 1, default 365. If it is zero or less, the app uses 365. The worksheet dialog, the reports and the job use it as the default window.
- The A threshold must not be higher than the B threshold. Otherwise the page shows: "The A threshold (80 %) must not be higher than the B threshold (70 %)." When you raise both, change B first.
- The action **Reset Thresholds to Defaults** sets every model to A 80, B 95 and 365 days. It does not change the other setup fields.

### 4.3 Counting Policy

| Field | Use |
|---|---|
| Update Phys. Invt. Counting Codes | When on, applying classes also sets the physical inventory counting period code on items, taken from the counting policy. |
| Update SKU Counting Codes | Also sets the code on stockkeeping units. Only works when the field above is on. |
| Counting Policy Code | The policy to use. A code that does not exist is created with all 24 lines. Lookup lists the policies; AssistEdit opens the policy card (and fills the code **DEFAULT** if it was blank). |

### 4.4 Actions

| Action | Use |
|---|---|
| ABC Inventory Worksheet | Opens the worksheet. |
| ABC History | Opens the history list. |
| Counting Policy | Opens the card of the selected policy; shows "Select a Counting Policy Code first." if the field is blank. |
| ABC Analysis Report | Prints the ranked list for a model and period. |
| Create/Enable Job Queue | Creates or enables the daily job (section 6). |
| Reset Thresholds to Defaults | See above. |

## 5. Counting policies

A counting policy maps each model and class to a physical inventory counting period.

1. Create the counting periods first: **Phys. Invt. Counting Periods** (for example MONTHLY 12 times a year, QUARTERLY 4, YEARLY 1).
2. Open **ABC Counting Policies** and open the policy. The lines are one per model and class (A, B, C, D). Set **Counting Period Code** on the lines you want; leave it blank where an item's code should not change.
3. In setup, select the policy in **Counting Policy Code** and switch on **Update Phys. Invt. Counting Codes** (and **Update SKU Counting Codes** if you count per location).

Rules:

- The code is set only when classes are applied (worksheet or job), and only when the item's code differs.
- Items with **ABC Manual Override** are not touched.
- Switching the setting off does not clear codes already written.
- Use one model for counting. If two models have a period for the same class, the model applied last wins.
- You can keep several policies, for example per season, and switch in setup.

## 6. Daily job queue

Choose **Create/Enable Job Queue** in setup. The app looks for a job queue entry that runs codeunit **GSO ABC Analysis Job**. If there is none, it creates one with the description "ABC Inventory Analysis - Recalculation", recurring every 1,440 minutes (daily), starting now; if there is one, it makes sure it is recurring and sets it to Ready. A message gives the job ID.

Each run recalculates all six models, each with its own period, and applies the result (one history entry per model). If **Enabled** is off in setup, the job writes telemetry ABC-0021 and does nothing else.

- The entry runs under the user who created it. That user needs the Administrator permission set, the standard permissions to modify items and stockkeeping units, and the job queue permissions.
- Check the entry under **Job Queue Entries**: its status must be Ready, and the environment must have an active scheduler.
- A daily run on a large item list can take time; schedule it outside working hours by changing **Earliest Start Date/Time** on the entry.

## 7. Upgrade

Version 2.0.0.0 is a new app on AppSource with its own app ID (`c1ba7c02-6004-4c06-88e9-2a484e3d9eea`; the earlier 1.29.x has `fed0d995-8c8d-4fda-bd16-e10d112171fb`). It does not upgrade 1.29.x and does not migrate its classes, history or setup. After you install it, run the calculation again (apply each model, or run the job).

Future updates of 2.0.0.0 run the upgrade codeunit per company: it creates the setup and the default policy if missing, stores the installed version in setup and logs telemetry ABC-0002. Upgrade tag: `GSO-ABC-DefaultCountingPolicy-1.29`.

## 8. Data, privacy and telemetry

- All data stays in your tenant. Item and stockkeeping unit class fields are customer content; setup and policies are system metadata; the history is customer content, with the user ID classified as end-user identifiable information.
- The app sends operational telemetry to the publisher's Application Insights (scope ExtensionPublisher): install, upgrade, apply, apply failed, scheduled run and scheduled run skipped. It holds counts, model names, flags and versions only: no item numbers, amounts or user names. The events are listed in the Technical Reference.
- Privacy statement and EULA: see the links in the app's details on AppSource.

## 9. Troubleshooting

| Symptom | Cause and fix |
|---|---|
| Worksheet empty | Check the dates, blocked items, **Exclude from ABC**, **Exclude Non-Inventory Items**, and **Class Zero Consumption as D**. The period must contain posted entries. |
| Classes do not change for some items | **ABC Manual Override** is on, or the item had no value and **Class Zero Consumption as D** is off. |
| Counting period does not change | **Update Phys. Invt. Counting Codes** is off, the policy line has no period, or classes were only calculated, not applied. For stockkeeping units, **Update SKU Counting Codes** is needed too. |
| The job does not run | **Enabled** is off in setup, the entry is not Ready, there is no active scheduler, or the creating user lost permissions. |
| A user cannot use **Create/Enable Job Queue** | The action needs the Administrator permission set. |
| A user cannot delete history | The User permission set has no delete right on history. |
| Permission error when calculating | The user lacks read rights on item ledger entries or value entries. Add a standard inventory permission set. |
| Error "The A threshold ... must not be higher than the B threshold ..." | Raise B before A, or lower A. |
| Translations missing | Supported languages: en-US, en-GB, de-DE, fr-FR, es-ES, it-IT, el-GR, nl-NL. Other languages show English. |

## 10. Support

The app is free and has no support contract. Contact details (email, telephone, contact form) are on the product page: https://gmsoftdynamics.com/apps/free/abc-inventory-analysis/support/
