# Object IDs - moved on 4 Dec 2026

All objects, table-extension fields and enum-extension values of **ABC Inventory Analysis** moved from `73033660-73033689` into **`73031425-73031454`**, a block in a Microsoft-assigned GMSOFT range (registry: `00-Portfolio/GMSOFT_Object_ID_Ranges.xlsx`, plan: `00-Portfolio/GMSOFT_Renumber_Plan_2026-12-04.xlsx`). The old range lies in 73032000-73034059, which Microsoft assigned to other partners. Because released versions cannot be upgraded to these IDs, the app has a NEW app ID `d6a6edfd-8b0a-4a9b-8087-b486c9b2c507` (was `fed0d995-8c8d-4fda-bd16-e10d112171fb`); it does not upgrade the old app, so existing customers install it as a new app. AppSourceCop has no baseline until it is released.

| Kind | Type / base table | Name | Object | Old ID | New ID |
|---|---|---|---|---|---|
| object | codeunit | GSO ABC Analysis Job |  | 73033670 | 73031425 |
| object | codeunit | GSO ABC Install |  | 73033671 | 73031426 |
| object | codeunit | GSO ABC Job Queue Helper |  | 73033672 | 73031427 |
| object | codeunit | GSO ABC Telemetry |  | 73033673 | 73031428 |
| object | codeunit | GSO ABC Analysis Mgt. |  | 73033674 | 73031429 |
| object | codeunit | GSO ABC Worksheet Export |  | 73033675 | 73031430 |
| object | codeunit | GSO ABC Worksheet Stats |  | 73033676 | 73031431 |
| object | codeunit | GSO ABC Upgrade |  | 73033677 | 73031432 |
| object | codeunit | GSO ABC Upgrade Tags |  | 73033678 | 73031433 |
| object | enum | GSO ABC Class |  | 73033670 | 73031425 |
| object | enum | GSO ABC Model |  | 73033671 | 73031426 |
| object | page | GSO ABC Analysis Setup |  | 73033670 | 73031425 |
| object | page | GSO ABC Counting Policy List |  | 73033671 | 73031426 |
| object | page | GSO ABC Count Policy Subform |  | 73033672 | 73031427 |
| object | page | GSO ABC Counting Policy Card |  | 73033673 | 73031428 |
| object | page | GSO ABC Worksheet |  | 73033674 | 73031429 |
| object | page | GSO ABC Worksheet Params |  | 73033675 | 73031430 |
| object | page | GSO ABC Stats Part |  | 73033676 | 73031431 |
| object | page | GSO ABC History |  | 73033677 | 73031432 |
| object | page | GSO ABC History Lines |  | 73033678 | 73031433 |
| object | page | GSO ABC History Card |  | 73033679 | 73031434 |
| object | pageextension | GSO Item Card Ext. |  | 73033670 | 73031425 |
| object | pageextension | GSO Item List Ext. |  | 73033671 | 73031426 |
| object | pageextension | GSO ABC Inventory Manager RC |  | 73033672 | 73031427 |
| object | pageextension | GSO SKU Card Ext. |  | 73033673 | 73031428 |
| object | pageextension | GSO ABC Business Manager RC |  | 73033674 | 73031429 |
| object | pageextension | GSO ABC Order Processor RC |  | 73033675 | 73031430 |
| object | permissionset | GSO ABC ADMIN |  | 73033670 | 73031425 |
| object | permissionset | GSO ABC USER |  | 73033671 | 73031426 |
| object | report | GSO ABC Distribution |  | 73033670 | 73031425 |
| object | report | GSO ABC Item Movement |  | 73033671 | 73031426 |
| object | report | GSO ABC Analysis |  | 73033672 | 73031427 |
| object | report | GSO ABC Exceptions |  | 73033673 | 73031428 |
| object | report | GSO ABC Comparison |  | 73033674 | 73031429 |
| object | report | GSO ABC Detail by Class |  | 73033675 | 73031430 |
| object | table | GSO ABC Analysis Setup |  | 73033670 | 73031425 |
| object | table | GSO ABC Counting Policy Header |  | 73033671 | 73031426 |
| object | table | GSO ABC Counting Policy Line |  | 73033672 | 73031427 |
| object | table | GSO ABC Preview Line |  | 73033673 | 73031428 |
| object | table | GSO ABC History Header |  | 73033674 | 73031429 |
| object | table | GSO ABC History Line |  | 73033675 | 73031430 |
| object | table | GSO ABC Stats |  | 73033676 | 73031431 |
| object | tableextension | GSO ABC Item Ext. |  | 73033670 | 73031425 |
| object | tableextension | GSO ABC SKU Ext. |  | 73033671 | 73031426 |
| ext. field | Item | GSO Manual Override | GSO ABC Item Ext. | 73033670 | 73031425 |
| ext. field | Item | GSO Exclude | GSO ABC Item Ext. | 73033671 | 73031426 |
| ext. field | Item | GSO Class (Revenue) | GSO ABC Item Ext. | 73033672 | 73031427 |
| ext. field | Item | GSO Class (Gross Profit) | GSO ABC Item Ext. | 73033673 | 73031428 |
| ext. field | Item | GSO Class (COGS) | GSO ABC Item Ext. | 73033674 | 73031429 |
| ext. field | Item | GSO Last Calc (Revenue) | GSO ABC Item Ext. | 73033675 | 73031430 |
| ext. field | Item | GSO Last Calc (GP) | GSO ABC Item Ext. | 73033676 | 73031431 |
| ext. field | Item | GSO Last Calc (COGS) | GSO ABC Item Ext. | 73033677 | 73031432 |
| ext. field | Item | GSO Class (Usage Value) | GSO ABC Item Ext. | 73033678 | 73031433 |
| ext. field | Item | GSO Last Calc (Usage Value) | GSO ABC Item Ext. | 73033679 | 73031434 |
| ext. field | Item | GSO Class (GMROII) | GSO ABC Item Ext. | 73033680 | 73031435 |
| ext. field | Item | GSO Last Calc (GMROII) | GSO ABC Item Ext. | 73033681 | 73031436 |
| ext. field | Item | GSO Class (Pick Frequency) | GSO ABC Item Ext. | 73033682 | 73031437 |
| ext. field | Item | GSO Last Calc (Pick Freq) | GSO ABC Item Ext. | 73033683 | 73031438 |
| ext. field | Stockkeeping Unit | GSO Class (Revenue) | GSO ABC SKU Ext. | 73033670 | 73031425 |
| ext. field | Stockkeeping Unit | GSO Class (Gross Profit) | GSO ABC SKU Ext. | 73033671 | 73031426 |
| ext. field | Stockkeeping Unit | GSO Class (COGS) | GSO ABC SKU Ext. | 73033672 | 73031427 |
| ext. field | Stockkeeping Unit | GSO Last Calc (Revenue) | GSO ABC SKU Ext. | 73033673 | 73031428 |
| ext. field | Stockkeeping Unit | GSO Last Calc (GP) | GSO ABC SKU Ext. | 73033674 | 73031429 |
| ext. field | Stockkeeping Unit | GSO Last Calc (COGS) | GSO ABC SKU Ext. | 73033675 | 73031430 |
| ext. field | Stockkeeping Unit | GSO Class (Usage Value) | GSO ABC SKU Ext. | 73033676 | 73031431 |
| ext. field | Stockkeeping Unit | GSO Last Calc (Usage Value) | GSO ABC SKU Ext. | 73033677 | 73031432 |
| ext. field | Stockkeeping Unit | GSO Class (GMROII) | GSO ABC SKU Ext. | 73033678 | 73031433 |
| ext. field | Stockkeeping Unit | GSO Last Calc (GMROII) | GSO ABC SKU Ext. | 73033679 | 73031434 |
| ext. field | Stockkeeping Unit | GSO Class (Pick Frequency) | GSO ABC SKU Ext. | 73033680 | 73031435 |
| ext. field | Stockkeeping Unit | GSO Last Calc (Pick Freq) | GSO ABC SKU Ext. | 73033681 | 73031436 |
