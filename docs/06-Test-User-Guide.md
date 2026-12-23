---
title: "ABC Inventory Analysis"
subtitle: "6. Test User Guide"
version: "2.0.0.0"
date: "2026-12-14"
---

# ABC Inventory Analysis: Test User Guide

This guide is for developers, QA and key users. Part A explains the automated test app. Part B is the user acceptance test (UAT) checklist to run before go-live or before an AppSource submission.

# Part A: Automated tests

## A1. The test app

| Property | Value |
|---|---|
| Name | ABC Inventory Analysis Tests |
| ID | `c2f1d6e4-7a3b-4d58-9f0e-2a6b8c4d1e01` |
| Version | 2.0.0.0, depends on ABC Inventory Analysis 2.0.0.0 |
| Other dependencies | Library Assert (`dd0be2ea-f733-4d65-bb34-a28f4624fb14`) and Application Test Library (`d852d5d2-a39d-4179-baeb-f99a19e32510`), both 29.0.0.0 |
| Object IDs | 50000-50099 |
| Folder | `source/test` |

The tests are in a separate app, so the AppSource package contains no test code. All test codeunits have `Subtype = Test` and `TestPermissions = Disabled`.

## A2. Test codeunits

| ID | Codeunit | Tests | Covers |
|---|---|---|---|
| 50000 | GSO ABC Analysis Tests | 14 | Revenue classes by cumulative share, class D on or off, excluded items, gross profit, COGS, pick frequency, apply to items, SKUs and history, Manual Override, apply without a preview, counting period from the policy, default policy lines, default dates, statistics |
| 50001 | GSO ABC Model Tests | 29 | Usage Value (including returns) and GMROII, the thresholds and period of every model, losses, non-inventory and blocked items, preview rebuilt on every calculation, setup defaults, threshold order check, apply for every model, SKU counting code switch, Last Run, history contents and deletion |
| 50002 | GSO ABC Scheduled Run Tests | 9 | `RecalculateAllModels` with and without apply, models without value, the job when enabled and disabled, upgrade tag registration, telemetry procedures |
| 50003 | GSO ABC Report Tests | 10 | The dataset of all six reports, read from the XML output |
| 50004 | GSO ABC Page Tests | 22 | Worksheet (apply and export need a preview), parameter dialog, statistics factbox, setup page and default policy, history card and Excel export, counting policy card, item and SKU pages |
| 50010 | GSO ABC Test Library | - | Shared helpers: items, postings, thresholds, periods, SKUs, counting periods (not a test codeunit) |
| 50011 | GSO ABC Test Subscribers | - | Manually bound subscribers that stop Excel downloads and task scheduling during tests |

Total: **84 tests** in 5 codeunits.

Isolation: every test codeunit posts in a year of its own (2095 to 2099) and every test on a day of its own, so the standard demo data and the entries of other tests never fall inside the analysis window.

Not covered: the install and upgrade triggers. They only run on install or upgrade and cannot be called from a test; the procedures they call are covered in 50001 and 50002.

## A3. How to run

1. Use a Business Central 29 sandbox (a container or an online sandbox) where you may publish test apps. The app itself must be installed in the environment first.
2. Publish ABC Inventory Analysis, then ABC Inventory Analysis Tests, from VS Code (`F5`, or **AL: Publish without debugging**) or with the publishing tools you normally use.
3. Run the tests in either way:
   - **AL Test Tool** page in Business Central: choose **Get Test Codeunits** (add the codeunits 50000 to 50004), then **Run All**.
   - AL Test Runner extension in VS Code, or the VS Code Test Explorer, by codeunit or by test.
4. All tests must pass. Check that no test is skipped.

Notes:

- Run in a sandbox or demo company, never in a production company. The tests create their own items and postings in the years 2095 to 2099.
- Each test starts by resetting the ABC setup to A 80 %, B 95 %, 365 days for every model, with class D, non-inventory exclusion and counting codes off, and by clearing the allowed posting date range in General Ledger Setup and for the current user in User Setup, so that the postings in the far future are accepted. Do not run them in a company whose setup you want to keep.
- A sandbox without the AppSource listing is fine: the app has no entitlements.

## A4. Adding a test

- Use `GSO ABC Test Library` for items, postings and thresholds; add a helper there instead of copying code.
- Post on a date inside your codeunit's year and call `Initialize` with that year.
- Add the test to the matching codeunit, keep `[Test]` procedures independent, and update the table above.

# Part B: User acceptance test (UAT)

Run in a sandbox with posted sales, consumption and purchase entries (for example CRONUS). Mark each line **Pass** or **Fail** and note the tester and date.

## B1. Installation and setup

| # | Step | Expected result | Result |
|---|---|---|---|
| 1 | Install the app | Installation succeeds; no error in any company | |
| 2 | Open **ABC Inventory Analysis Setup** | Page opens; Enabled, Class Zero Consumption as D and Exclude Non-Inventory Items are on; every model has A 80, B 95, 365 days; Counting Policy Code is DEFAULT | |
| 3 | Open **ABC Counting Policies** | Policy DEFAULT exists with 24 lines (6 models x A, B, C, D), counting periods empty | |
| 4 | Set Revenue A to 96 | Error: the A threshold must not be higher than the B threshold | |
| 5 | Change Revenue A to 70 and choose **Reset Thresholds to Defaults** | Message that all thresholds were reset; Revenue A is 80 again | |
| 6 | Assign **ABC Inventory - User** to a test user and open the worksheet | The worksheet opens | |

## B2. Calculation and apply

| # | Step | Expected result | Result |
|---|---|---|---|
| 1 | Worksheet > **Calculate...** | Dialog with ABC Model Revenue and dates filled from setup | |
| 2 | Set Start Date after End Date and choose OK | Error: Start Date must not be after End Date | |
| 3 | Calculate Revenue with a valid period | Message "Preview calculated: n lines"; lines sorted by value, highest first; Cum. % grows to 100; Class A, B, C (and D) set by the thresholds | |
| 4 | Check the **Statistics** factbox | Counts and amounts per class add up to the totals; shares add up to 100 % | |
| 5 | **Export to Excel** | Workbook with sheets Preview and Statistics | |
| 6 | Open an item before applying | Class is blank or the earlier class: nothing was written | |
| 7 | **Apply to Items/SKUs**, confirm | Message "Classes applied: n items updated" | |
| 8 | Open the Item Card, **ABC Classification** | Revenue class and Last Calculated time are set; other models unchanged | |
| 9 | Open a stockkeeping unit of that item | Revenue class is set | |
| 10 | Repeat steps 3 and 7 for Gross Profit, Value / COGS, Usage Value, GMROII and Pick Frequency | Each model fills its own class and time | |
| 11 | Close and reopen the worksheet, choose **Apply to Items/SKUs** | Error: there are no preview lines | |

## B3. Item controls and class D

| # | Step | Expected result | Result |
|---|---|---|---|
| 1 | Switch on **ABC Manual Override** for an item, recalculate and apply | The item's class and time do not change; the item is in the history run | |
| 2 | Switch on **Exclude from ABC** for another item and calculate | The item is not in the preview | |
| 3 | Block an item and calculate | The item is not in the preview | |
| 4 | Create an item without entries, calculate with **Class Zero Consumption as D** on | The item is in the preview with value 0 and class D | |
| 5 | Switch the setting off and calculate | The item is not in the preview | |
| 6 | Create a Service item, calculate with **Exclude Non-Inventory Items** on and off | Left out when on; listed (class D or by value) when off | |

## B4. Counting policy

| # | Step | Expected result | Result |
|---|---|---|---|
| 1 | Create counting periods (monthly, quarterly, yearly) | Periods exist | |
| 2 | In policy DEFAULT set Revenue A to monthly, B to quarterly, C and D to yearly | Lines saved | |
| 3 | Switch on **Update Phys. Invt. Counting Codes** and apply a Revenue run | Class A items get the monthly code, B the quarterly code, C and D the yearly code | |
| 4 | Item with Manual Override | Counting code unchanged | |
| 5 | Stockkeeping unit of a class A item | Code unchanged while **Update SKU Counting Codes** is off; set after switching it on and applying again | |
| 6 | Type a new code in **Counting Policy Code** | The policy is created with 24 lines | |
| 7 | **Counting Policy** action with the code blank | Error: Select a Counting Policy Code first | |

## B5. History

| # | Step | Expected result | Result |
|---|---|---|---|
| 1 | Open **ABC History** | One line per applied run with model, dates, item count, total amount, user and time | |
| 2 | Open a run | Amount, count and share per class; item lines | |
| 3 | **Export Lines to Excel** | Workbook with the lines | |
| 4 | As Administrator delete a run | Run and its lines are gone; item classes are unchanged | |
| 5 | As a User-set user try to delete a run | Not allowed | |

## B6. Reports

| # | Report | Expected result | Result |
|---|---|---|---|
| 1 | ABC Inventory Analysis | Ranked list as in the worksheet; blank dates use the model's period | |
| 2 | ABC Class Distribution Report | Per class item count, value, shares; item and category filters work | |
| 3 | ABC Detail by Class Report | Items with applied class; class filter A shows class A only; items without value are not listed | |
| 4 | ABC Multi-Model Comparison | Six classes and values per item; indicator Consistent, Minor Variance, Inconsistent or n/a | |
| 5 | ABC Item Movement Report | Without **Compare to Date**: error "Please specify a comparison date." With a date: only items whose class changed | |
| 6 | ABC Exception Report | Items never classified are listed as Never Calculated. Items whose latest classification is older than **Outdated Threshold (Days)** are listed as Outdated: test with an old classification or on a later day | |

## B7. Job queue

| # | Step | Expected result | Result |
|---|---|---|---|
| 1 | **Create/Enable Job Queue** | Message with the job ID; entry "ABC Inventory Analysis - Recalculation", daily | |
| 2 | Choose the action again | Message that the existing entry was scheduled; no second entry | |
| 3 | Run the entry once | One history run per model; **Last Run** updated | |
| 4 | Switch **Enabled** off and run again | No new history runs | |
| 5 | As a User-set user choose **Create/Enable Job Queue** | Not allowed (needs the Administrator set) | |

## B8. Sign-off

| Item | Value |
|---|---|
| Tester | |
| Date | |
| Business Central version | |
| App version | 2.0.0.0 |
| Result | Pass / Fail |
