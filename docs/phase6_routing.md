# Phase 6 Routing and Parasitic Extraction

## 1. Routing Flow
1. **Global Routing (FastRoute)**:
   - Layer assignments: `met1` through `met5`.
   - Congestion avoidance through capacity adjustments on dense lower layers (`met1`, `met2`).
2. **Detailed Routing (TritonRoute)**:
   - Grid-based multi-threaded detailed routing.
   - DRC-clean pin connections, via enclosure enforcement, and wire spacing compliance.
3. **Parasitic RC Extraction (SPEF)**:
   - Wire capacitance and resistance calculated using SkyWater 130nm RC extraction rules (`rcx_rules.rules`).
   - Output: `rv32i_soc_top.spef`.
