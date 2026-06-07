# 8-bit Synchronous FIFO — RTL to GDSII (Synopsys Flow)

Complete RTL-to-GDSII implementation of an 8-deep, 8-bit synchronous FIFO using Synopsys EDA tools.

## Overview

| Parameter | Value |
|---|---|
| Data width | 8 bits |
| Depth | 8 entries |
| Reset | Active-low synchronous |
| Technology | saed32nm (Synopsys workshop PDK) |
| Clock period (synthesis) | 4 ns |
| Clock period (post-route) | 6 ns |

## Files

| File | Description |
|---|---|
| `fifo_design.v` | RTL — FIFO with read/write pointers, count-based full/empty flags |
| `fifo_tb.v` | Self-checking VCS testbench |
| `FIFO.sdc` | Timing constraints (4 ns clock, setup/hold uncertainty) |

## Design Details

- Separate 3-bit read (`rd_ptr`) and write (`wr_ptr`) pointers with natural wrap
- 4-bit count register tracks occupancy (0 to 8)
- `notFull` = count ≠ 8, `notEmpty` = count ≠ 0
- Simultaneous read/write supported — count unchanged

## Testbench Coverage

All 5 test cases passed in VCS simulation:

| Test | Result |
|---|---|
| Reset behavior (empty=1, full=0) | PASS |
| Fill to full (8 writes) | PASS |
| Overflow attempt | PASS |
| Read to empty | PASS |
| Simultaneous R/W | PASS |

## QoR Results (Design Compiler)

| Metric | Value |
|---|---|
| Leaf cell count | 512 |
| Combinational cells | 366 |
| Sequential cells | 146 |
| Design area | 2194.5 µm² |
| Critical path length | 3.92 ns |
| Setup slack (synthesis) | MET |
| Hold slack (post-route) | 0.01 ns MET |
| DRV violations | 0 |

## Physical Implementation (Synopsys ICC2)

- Floorplanning at 0.6 core utilization
- Power mesh on M6/M7/M8 layers
- Timing-driven routing with antenna diode insertion (CTS with CCD)
- Post-route STA in PrimeTime — timing closure at 6 ns clock
- GDSII generated successfully

## Tools Used

- Synopsys VCS + Verdi (simulation)
- Synopsys Design Compiler (synthesis)
- Synopsys IC Compiler II (physical design)
- Synopsys PrimeTime (STA)
