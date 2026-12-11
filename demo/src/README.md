# ABC Inventory Analysis Demo Data

Object IDs 60000-60099, a block of its own so the app can share a sandbox with other GMSOFT demo apps. The codeunits start at 60010 because BOM Change Control Demo Data still uses 60000.
Codeunit 60010 "GSO ABC Demo Data" prepares setup, counting periods and a counting policy, and applies a first Revenue run.
It runs once per company on install (codeunit 60011) and only fills in what is empty.
