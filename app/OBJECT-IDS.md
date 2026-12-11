# Object IDs - ABC Inventory Analysis 2.0.0.0

Version 2.0.0.0 (11 Dec 2026) is a new app ID, `c1ba7c02-6004-4c06-88e9-2a484e3d9eea` (1.29.x used `fed0d995-8c8d-4fda-bd16-e10d112171fb`), submitted to AppSource as a new offer. All objects and table-extension fields sit in **`73569775-73569800`** (uses 73569775-73569788), in the second Microsoft-assigned GMSOFT range. The block lies inside the range declared by Material Certificate Manager (73569595-73569814), which uses IDs only up to 73569657; before adding an object here, check that MCM does not use the same ID for the same object type.

Released 1.29.x used 73033660-73033689 (a range Microsoft assigned to other partners). On 4 Dec 2026 the code moved to 73031425-73031454 (never released), and on 11 Dec 2026 to the block above.

| Kind | Type / base table | Name | Object | 1.29.x ID | 4 Dec 2026 ID | 2.0.0.0 ID |
|---|---|---|---|---|---|---|
| object | codeunit | GSO ABC Analysis Job |  | 73033670 | 73031425 | 73569775 |
| object | codeunit | GSO ABC Install |  | 73033671 | 73031426 | 73569776 |
| object | codeunit | GSO ABC Job Queue Helper |  | 73033672 | 73031427 | 73569777 |
| object | codeunit | GSO ABC Telemetry |  | 73033673 | 73031428 | 73569778 |
| object | codeunit | GSO ABC Analysis Mgt. |  | 73033674 | 73031429 | 73569779 |
| object | codeunit | GSO ABC Worksheet Export |  | 73033675 | 73031430 | 73569780 |
| object | codeunit | GSO ABC Worksheet Stats |  | 73033676 | 73031431 | 73569781 |
| object | codeunit | GSO ABC Upgrade |  | 73033677 | 73031432 | 73569782 |
| object | codeunit | GSO ABC Upgrade Tags |  | 73033678 | 73031433 | 73569783 |
| object | enum | GSO ABC Class |  | 73033670 | 73031425 | 73569775 |
| object | enum | GSO ABC Model |  | 73033671 | 73031426 | 73569776 |
| object | page | GSO ABC Analysis Setup |  | 73033670 | 73031425 | 73569775 |
| object | page | GSO ABC Counting Policy List |  | 73033671 | 73031426 | 73569776 |
| object | page | GSO ABC Count Policy Subform |  | 73033672 | 73031427 | 73569777 |
| object | page | GSO ABC Counting Policy Card |  | 73033673 | 73031428 | 73569778 |
| object | page | GSO ABC Worksheet |  | 73033674 | 73031429 | 73569779 |
| object | page | GSO ABC Worksheet Params |  | 73033675 | 73031430 | 73569780 |
| object | page | GSO ABC Stats Part |  | 73033676 | 73031431 | 73569781 |
| object | page | GSO ABC History |  | 73033677 | 73031432 | 73569782 |
| object | page | GSO ABC History Lines |  | 73033678 | 73031433 | 73569783 |
| object | page | GSO ABC History Card |  | 73033679 | 73031434 | 73569784 |
| object | pageextension | GSO Item Card Ext. |  | 73033670 | 73031425 | 73569775 |
| object | pageextension | GSO Item List Ext. |  | 73033671 | 73031426 | 73569776 |
| object | pageextension | GSO ABC Inventory Manager RC |  | 73033672 | 73031427 | 73569777 |
| object | pageextension | GSO SKU Card Ext. |  | 73033673 | 73031428 | 73569778 |
| object | pageextension | GSO ABC Business Manager RC |  | 73033674 | 73031429 | 73569779 |
| object | pageextension | GSO ABC Order Processor RC |  | 73033675 | 73031430 | 73569780 |
| object | permissionset | GSO ABC ADMIN |  | 73033670 | 73031425 | 73569775 |
| object | permissionset | GSO ABC USER |  | 73033671 | 73031426 | 73569776 |
| object | report | GSO ABC Distribution |  | 73033670 | 73031425 | 73569775 |
| object | report | GSO ABC Item Movement |  | 73033671 | 73031426 | 73569776 |
| object | report | GSO ABC Analysis |  | 73033672 | 73031427 | 73569777 |
| object | report | GSO ABC Exceptions |  | 73033673 | 73031428 | 73569778 |
| object | report | GSO ABC Comparison |  | 73033674 | 73031429 | 73569779 |
| object | report | GSO ABC Detail by Class |  | 73033675 | 73031430 | 73569780 |
| object | table | GSO ABC Analysis Setup |  | 73033670 | 73031425 | 73569775 |
| object | table | GSO ABC Counting Policy Header |  | 73033671 | 73031426 | 73569776 |
| object | table | GSO ABC Counting Policy Line |  | 73033672 | 73031427 | 73569777 |
| object | table | GSO ABC Preview Line |  | 73033673 | 73031428 | 73569778 |
| object | table | GSO ABC History Header |  | 73033674 | 73031429 | 73569779 |
| object | table | GSO ABC History Line |  | 73033675 | 73031430 | 73569780 |
| object | table | GSO ABC Stats |  | 73033676 | 73031431 | 73569781 |
| object | tableextension | GSO ABC Item Ext. |  | 73033670 | 73031425 | 73569775 |
| object | tableextension | GSO ABC SKU Ext. |  | 73033671 | 73031426 | 73569776 |
| ext. field | Item | GSO Manual Override | GSO ABC Item Ext. | 73033670 | 73031425 | 73569775 |
| ext. field | Item | GSO Exclude | GSO ABC Item Ext. | 73033671 | 73031426 | 73569776 |
| ext. field | Item | GSO Class (Revenue) | GSO ABC Item Ext. | 73033672 | 73031427 | 73569777 |
| ext. field | Item | GSO Class (Gross Profit) | GSO ABC Item Ext. | 73033673 | 73031428 | 73569778 |
| ext. field | Item | GSO Class (COGS) | GSO ABC Item Ext. | 73033674 | 73031429 | 73569779 |
| ext. field | Item | GSO Last Calc (Revenue) | GSO ABC Item Ext. | 73033675 | 73031430 | 73569780 |
| ext. field | Item | GSO Last Calc (GP) | GSO ABC Item Ext. | 73033676 | 73031431 | 73569781 |
| ext. field | Item | GSO Last Calc (COGS) | GSO ABC Item Ext. | 73033677 | 73031432 | 73569782 |
| ext. field | Item | GSO Class (Usage Value) | GSO ABC Item Ext. | 73033678 | 73031433 | 73569783 |
| ext. field | Item | GSO Last Calc (Usage Value) | GSO ABC Item Ext. | 73033679 | 73031434 | 73569784 |
| ext. field | Item | GSO Class (GMROII) | GSO ABC Item Ext. | 73033680 | 73031435 | 73569785 |
| ext. field | Item | GSO Last Calc (GMROII) | GSO ABC Item Ext. | 73033681 | 73031436 | 73569786 |
| ext. field | Item | GSO Class (Pick Frequency) | GSO ABC Item Ext. | 73033682 | 73031437 | 73569787 |
| ext. field | Item | GSO Last Calc (Pick Freq) | GSO ABC Item Ext. | 73033683 | 73031438 | 73569788 |
| ext. field | Stockkeeping Unit | GSO Class (Revenue) | GSO ABC SKU Ext. | 73033670 | 73031425 | 73569775 |
| ext. field | Stockkeeping Unit | GSO Class (Gross Profit) | GSO ABC SKU Ext. | 73033671 | 73031426 | 73569776 |
| ext. field | Stockkeeping Unit | GSO Class (COGS) | GSO ABC SKU Ext. | 73033672 | 73031427 | 73569777 |
| ext. field | Stockkeeping Unit | GSO Last Calc (Revenue) | GSO ABC SKU Ext. | 73033673 | 73031428 | 73569778 |
| ext. field | Stockkeeping Unit | GSO Last Calc (GP) | GSO ABC SKU Ext. | 73033674 | 73031429 | 73569779 |
| ext. field | Stockkeeping Unit | GSO Last Calc (COGS) | GSO ABC SKU Ext. | 73033675 | 73031430 | 73569780 |
| ext. field | Stockkeeping Unit | GSO Class (Usage Value) | GSO ABC SKU Ext. | 73033676 | 73031431 | 73569781 |
| ext. field | Stockkeeping Unit | GSO Last Calc (Usage Value) | GSO ABC SKU Ext. | 73033677 | 73031432 | 73569782 |
| ext. field | Stockkeeping Unit | GSO Class (GMROII) | GSO ABC SKU Ext. | 73033678 | 73031433 | 73569783 |
| ext. field | Stockkeeping Unit | GSO Last Calc (GMROII) | GSO ABC SKU Ext. | 73033679 | 73031434 | 73569784 |
| ext. field | Stockkeeping Unit | GSO Class (Pick Frequency) | GSO ABC SKU Ext. | 73033680 | 73031435 | 73569785 |
| ext. field | Stockkeeping Unit | GSO Last Calc (Pick Freq) | GSO ABC SKU Ext. | 73033681 | 73031436 | 73569786 |
