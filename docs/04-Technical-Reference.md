---
title: "ABC Inventory Analysis"
subtitle: "4. Technical Reference"
version: "2.0.0.0"
date: "2026-12-14"
---

# ABC Inventory Analysis: Technical Reference

For developers, partners and integrators. It describes the app as built from the `main` branch of `grigoriosmavrogeorgis/bc-abc-inventory-analysis` at version 2.0.0.0.

## 1. App identity

| Property | Value |
|---|---|
| App ID | `c1ba7c02-6004-4c06-88e9-2a484e3d9eea` (1.29.x: `fed0d995-8c8d-4fda-bd16-e10d112171fb`) |
| Name | ABC Inventory Analysis |
| Publisher | GMSOFT Limited |
| Version | 2.0.0.0 |
| Platform / Application | 29.0.0.0 |
| Runtime | 18.0 |
| Target | Cloud |
| Namespace | `GMSoft.ABCInventoryAnalysis` |
| Object IDs | 73569775-73569800 (uses 73569775-73569788) |
| Affix | `GSO ` (mandatory prefix in `AppSourceCop.json`) |
| Features | `NoImplicitWith`, `TranslationFile` |
| Locales | en-US (source), en-GB, de-DE, el-GR, es-ES, fr-FR, it-IT, nl-NL |
| Dependencies | None |
| Resource exposure | Debugging, source download and source in symbols not allowed |
| Supported countries | 72 (`AppSourceCop.json`) |
| Licence | All rights reserved, see LICENSE; no licence checks in code |

Companion apps in the same repository:

| App | ID | Version | Object IDs |
|---|---|---|---|
| ABC Inventory Analysis Tests | `c2f1d6e4-7a3b-4d58-9f0e-2a6b8c4d1e01` | 2.0.0.0 | 50000-50099 |
| ABC Inventory Analysis Demo Data | `d3a2e7f5-8b4c-4e69-a01f-3b7c9d5e2f02` | 2.0.0.0 | 60000-60099 (uses 60010-60011) |

Object IDs lie inside the range declared by Material Certificate Manager (73569595-73569814), which uses IDs only up to 73569657. Before adding an object, check that MCM does not use the same ID for the same object type. The old-to-new ID list is in `app/OBJECT-IDS.md`.

## 2. Repository layout

```
source/
  app/      the AppSource app (src/, Translations/, app.json, AppSourceCop.json, OBJECT-IDS.md)
  test/     automated tests (src/)
  demo/     demo data app (src/)
  docs/     this documentation set
  tools/translation/   XLIFF helper scripts
  CHANGELOG.md, README.md, LICENSE, .github/copilot-instructions.md
app/src/
  CodeUnit/ Enum/ Pages/ PagesExt/ PermisionSet/ Reports/ (with Layouts/) Tables/ TablesExt/
```

## 3. Architecture

```
Value Entry / Item Ledger Entry
        |  CalcItemValue (one value calculation per model)
        v
CalculatePreview --> temporary "GSO ABC Preview Line" --> Worksheet, reports
        |                                                  (Excel export, statistics)
        v  ApplyPreview
Item + Stockkeeping Unit class fields  +  History Header/Lines  +  counting period code
        ^
RecalculateAllModels <-- GSO ABC Analysis Job <-- Job Queue Entry
```

There is no posting event subscriber: classes change only when a run is applied. The only event subscriber is the upgrade-tag registration.

### 3.1 Ranking and classification

`CalculatePreview(Model, StartDate, EndDate, var TempPreview)`:

1. Reads the setup (defaults without inserting if missing).
2. Loops all items that are not blocked and not **GSO Exclude**; with **Exclude Non-Inventory** only `Type = Inventory`.
3. Value per item from `CalcItemValue`; a negative value becomes 0. Items with value 0 are kept only when **Zero Consumption as D** is on (class D).
4. Ranks by value descending, computes Value %, Cum. % and the class: `Cum. % <= A %` gives A, `<= B %` gives B, otherwise C. If the total is 0, no shares are computed.

`CalcItemValue(Model, StartDate, EndDate, ItemNo)` is the single value calculation, shared by the worksheet and all reports:

| Model | Source | Value |
|---|---|---|
| Revenue | Value Entry, types Sale, Consumption, Negative Adjmt. | Sum of Sales Amount (Actual) |
| Gross Profit | Value Entry, type Sale | Sales Amount (Actual) + Cost Amount (Actual) |
| COGS | Value Entry, types Sale, Consumption, Negative Adjmt. | Sum of the negative Cost Amount (Actual) entries, as a positive number; returns are not deducted |
| Usage Value | same | Minus the sum of Cost Amount (Actual): returns and corrections reduce it |
| GMROII | Value Entry (same types) and Item | (Sales Amount + Cost Amount) / (Inventory x Unit Cost) x 100; 0 if inventory value <= 0 or item not found |
| Pick Frequency | Item Ledger Entry, types Sale, Consumption | Number of entries |

`ApplyPreview(var TempPreview, Model, StartDate, EndDate): Integer`:

1. Ensures the setup (and, when counting codes are on, the policy).
2. Errors with `There are no preview lines to apply. Run Calculate first.` and logs ABC-0011 if the buffer is empty.
3. Inserts a `GSO ABC History Header` and, per line, a `GSO ABC History Line`. History is written for every line, including items with Manual Override.
4. For each item without `GSO Manual Override`: sets the class and last-calculated time for the model (`Modify(false)`), sets the counting period code if the policy maps one and it differs (`Validate` and `Modify(true)`), updates every SKU of the item the same way (counting code only if **Update SKU**). Counts the item as updated.
5. Sets Total Amount on the header and `Last Run` on the setup; logs ABC-0010.

`RecalculateAllModels(ApplyChanges)` loops the ordinals of the model enum, takes the default dates of each model, calculates, applies when the preview is not empty, then logs ABC-0020.

`GetDefaultDates`: end date = work date; start date = `CalcDate('<-nD>', EndDate)`, n from the model's period (365 if <= 0).

## 4. Tables

| ID | Table | Type | Purpose |
|---|---|---|---|
| 73569775 | GSO ABC Analysis Setup | Normal | One record, key `SETUP` |
| 73569776 | GSO ABC Counting Policy Header | Normal | Counting policy (Code[10], Description) |
| 73569777 | GSO ABC Counting Policy Line | Normal | Policy line: Header Code, Model, Class, Counting Period Code |
| 73569778 | GSO ABC Preview Line | Temporary | Ranked preview |
| 73569779 | GSO ABC History Header | Normal | One applied run; `OnDelete` deletes its lines |
| 73569780 | GSO ABC History Line | Normal | Item result per run |
| 73569781 | GSO ABC Stats | Temporary | Per-class statistics |

Table extensions: 73569775 on Item and 73569776 on Stockkeeping Unit.

### 4.1 Key fields

**GSO ABC Analysis Setup**: Primary Key (1), Enabled (10, InitValue true), Zero Consumption as D (32, true), Exclude Non-Inventory (33, true), Last Run (60), Last Upgraded To (70); per model A %, B %, Period (Days): Rev 100-102, GP 110-112, COGS 120-122, Usage Value 128, 129, 135, GMROII 136-138, Pick Freq 139-141 (A and B default 80 and 95, period 365; A must not exceed B, checked in `OnValidate`); Update Counting Codes (130), Update SKU (131), Counting Code Mapping ID (132, relation to policy header, `ValidateTableRelation = false`).

**GSO ABC Counting Policy Line**: primary key Header Code, Model, Class. Counting Period Code relates to `Phys. Invt. Counting Period`.

**GSO ABC Preview Line**: Line No., Item No., Description, Model, Value, Value %, Cum. %, Class; keys on Value, Class + Value, Item No.

**GSO ABC History Header**: Entry No. (AutoIncrement), Model, Start Date, End Date, Created By (EndUserIdentifiableInformation), Created At, Total Amount, Items Count. **History Line**: Entry No., Line No., Item No., Class, Value, Value %, Cum. %.

**Item extension (73569775-73569788)**: per model class (enum `GSO ABC Class`): `GSO Class (Revenue)` 777, `(Gross Profit)` 778, `(COGS)` 779, `(Usage Value)` 783, `(GMROII)` 785, `(Pick Frequency)` 787; last calculated (DateTime): `GSO Last Calc (Revenue)` 780, `(GP)` 781, `(COGS)` 782, `(Usage Value)` 784, `(GMROII)` 786, `(Pick Freq)` 788; control fields `GSO Manual Override` 775 and `GSO Exclude` 776 (all IDs 73569xxx).

**Stockkeeping Unit extension (73569775-73569786)**: the same six class fields (775, 776, 777, 781, 783, 785) and six last-calculated fields (778, 779, 780, 782, 784, 786); no control fields.

## 5. Enums

Both enums are `Extensible = false`, because the code has a case branch per value.

| ID | Enum | Values (ordinal) |
|---|---|---|
| 73569775 | GSO ABC Class | Unknown (0, caption blank), A (1), B (2), C (3), D (4, caption "D (No/Low)") |
| 73569776 | GSO ABC Model | Revenue (0), Gross Profit (1), COGS (2, caption "Value / COGS"), Usage Value (4), GMROII (5), Pick Frequency (6) |

Value 3 of the model enum is unused. Counting policy lines exist for every model and for classes A to D (24 lines, not for Unknown).

## 6. Codeunits

| ID | Codeunit | Responsibility |
|---|---|---|
| 73569775 | GSO ABC Analysis Job | Job queue target; skips with ABC-0021 when setup is disabled, else `RecalculateAllModels(true)` |
| 73569776 | GSO ABC Install | Install: setup, default policy, upgrade tag, ABC-0001 |
| 73569777 | GSO ABC Job Queue Helper | `CreateOrEnableJob` |
| 73569778 | GSO ABC Telemetry | Telemetry emitter (public) |
| 73569779 | GSO ABC Analysis Mgt. | Engine: `CalculatePreview`, `ApplyPreview`, `RecalculateAllModels`, `GetDefaultDates`, `CalcItemValue`, `GetSetup`, `EnsureSetup`, `EnsurePolicyExists` |
| 73569780 | GSO ABC Worksheet Export | Excel workbook (sheets Preview and Statistics) |
| 73569781 | GSO ABC Worksheet Stats | Builds class statistics from the preview |
| 73569782 | GSO ABC Upgrade | Upgrade: setup, default policy, version, ABC-0002 |
| 73569783 | GSO ABC Upgrade Tags | Registers upgrade tag `GSO-ABC-DefaultCountingPolicy-1.29` (internal) |

Callers should use `GSO ABC Analysis Mgt.` rather than duplicating the value calculation. The app has no integration or business events (section 9).

## 7. Pages

| ID | Page | Type | Notes |
|---|---|---|---|
| 73569775 | GSO ABC Analysis Setup | Card | Tell Me: Administration; help page `setup` |
| 73569776 | GSO ABC Counting Policy List | List | Administration |
| 73569777 | GSO ABC Count Policy Subform | ListPart | Policy lines |
| 73569778 | GSO ABC Counting Policy Card | Card | |
| 73569779 | GSO ABC Worksheet | Worksheet | Temporary source (Preview Line); Tasks |
| 73569780 | GSO ABC Worksheet Params | StandardDialog | Model, start and end date |
| 73569781 | GSO ABC Stats Part | ListPart | Statistics factbox |
| 73569782 | GSO ABC History | List | History; delete allowed |
| 73569783 | GSO ABC History Lines | ListPart | |
| 73569784 | GSO ABC History Card | Card | Per-class amounts and counts; action Export Lines to Excel |

Page extensions: `GSO Item Card Ext.` 73569775 (group ABC Classification after Planning), `GSO Item List Ext.` 73569776 (class columns; GMROII and Pick Frequency hidden by default), `GSO ABC Inventory Manager RC` 73569777 (extends Whse. Basic Role Center), `GSO SKU Card Ext.` 73569778 (Stockkeeping Unit Card), `GSO ABC Business Manager RC` 73569779, `GSO ABC Order Processor RC` 73569780. The role centre extensions add an ABC Inventory section with the worksheet, setup and history, and ABC reports under Reporting.

Context-sensitive help pages: `setup`, `worksheet`, `counting-policies`, `history`, `reports`, resolved against `contextSensitiveHelpUrl` in `app.json`.

## 8. Reports

All six use RDLC layouts in `app/src/Reports/Layouts`, category ReportsAndAnalysis. Dataset column names are referenced by the layouts: renaming a column needs the layout edited too.

| ID | Report | Layout | Request filters |
|---|---|---|---|
| 73569775 | GSO ABC Distribution | GSOABCDistribution.rdl | Model, dates, Item No., Item Category |
| 73569776 | GSO ABC Item Movement | GSOABCMovement.rdl | Model, Compare to Date; Item: No., Category, Gen. Prod. Posting Group |
| 73569777 | GSO ABC Analysis | GSOAnalysis.rdl | Model, dates |
| 73569778 | GSO ABC Exceptions | GSOABCExceptions.rdl | Outdated threshold (default 90), inventory threshold (default 10,000); Item: No., Category |
| 73569779 | GSO ABC Comparison | GSOABCComparison.rdl | Dates; Item: No., Category, Gen. Prod. Posting Group |
| 73569780 | GSO ABC Detail by Class | GSOABCDetailByClass.rdl | Model, class filter, dates; Item: No., Category, Gen. Prod. Posting Group |

Exception types: Never Calculated, Outdated, Inconsistent (classes more than one step apart; models never applied are ignored), Inventory Mismatch (Revenue class C and inventory x unit cost above the threshold), No Activity (no value entries in the Revenue period). Only the first matching type is shown for an item.

## 9. Events and APIs

The app publishes no integration events, business events or API pages, and subscribes only to `Upgrade Tag.OnGetPerCompanyUpgradeTags`. Integrations read the class fields on Item and Stockkeeping Unit, or the history tables, directly. To call the engine, use codeunit 73569779.

## 10. Telemetry

`Session.LogMessage` with `TelemetryScope::ExtensionPublisher`, data classification SystemMetadata, category `GSO.ABC` (dimension `Category`). Event IDs `ABC-00xx` are unique across GMSOFT apps, which share one Application Insights resource.

| Event ID | Meaning | Custom dimensions (besides Category) |
|---|---|---|
| ABC-0001 | App installed in a company | none |
| ABC-0002 | Company upgraded | appVersion |
| ABC-0010 | Classes applied | model, previewLines, itemsUpdated, updateCountingCodes |
| ABC-0011 | Apply stopped, no preview lines (Verbosity Error) | model |
| ABC-0020 | Scheduled recalculation finished | modelsProcessed, applyChanges |
| ABC-0021 | Scheduled run skipped, analysis disabled | none |

`LogInfo` and `LogError` in the telemetry codeunit are obsolete (since 29.1). Item numbers, amounts and user names are not sent.

## 11. Security

- Permission sets `GSO ABC ADMIN` (73569775, caption "ABC Inventory - Administrator") and `GSO ABC USER` (73569776, "ABC Inventory - User"), both assignable. See the Admin Guide for the rights. Every new object must be added to both.
- Tabledata for the two buffer tables (Preview Line, Stats) is granted RIMD in both sets for the session.
- The sets grant nothing on standard tables: users need standard rights on items, stockkeeping units, item ledger entries and value entries.
- Data classification: Setup and the two counting policy tables SystemMetadata; History Header, History Line, Preview Line and Stats CustomerContent (`Created By` is EndUserIdentifiableInformation); the class fields on Item and Stockkeeping Unit CustomerContent; last-calculated times and the control fields SystemMetadata.
- No entitlements and no licence checks (`src/entitlement` does not exist).

## 12. Build and release

- Compiler: AL Language 18 (`alc`) with CodeCop, UICop, AppSourceCop and ALCops (`ALCops.Common.dll`, `ALCops.LinterCop.dll`). The build must be clean.
- Symbols: Microsoft Application 29.0 in `.alpackages`.
- Signing: `90-Shared\scripts\signing\sign.ps1 -App <app folder>` (Azure Artifact Signing). Output in `releases\Signed`.
- Translations: XLIFF files in `app/Translations` (`ABC Inventory Analysis.<locale>.xlf`); the `.g.xlf` is generated. Helper scripts in `tools/translation`. After caption changes, rebuild, refresh the locale files and translate the new units.
- Upgrade tag: `GSO-ABC-DefaultCountingPolicy-1.29`.
