# PPA Optimization Comparison Report (SKY130 `sky130_fd_sc_hd` + 2× OpenRAM 2 KiB Macros)

- **Baseline Run (`phase6_baseline`)**: `physical_design/openlane/config_phase6.json` (`20.0 ns` / `50 MHz`, `SYNTH_STRATEGY = "AREA 0"`, `1650 × 1200 µm` die)
- **Optimized Run (`phase7_optimized`)**: `physical_design/openlane/config_phase7.json` (`15.0 ns` / `66.7 MHz`, `SYNTH_STRATEGY = "DELAY 4"`, `1550 × 1100 µm` die)
- **Memory Macro Configuration**: `USE_OPENRAM_2KB` (`2 × sky130_sram_2kbyte_1rw1r_32x512_8` hard macros from Volare `sky130A`)
- **Measured Metrics Compared**: 16 / 16 (Yosys + OpenSTA Post-Route Multi-Corner + OpenROAD + KLayout GDSII)

| Metric | Baseline (Phase 6) | Optimized (Phase 7) | Delta | % Change | Source |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **Target Clock Period** | `20.0 ns` (50.0 MHz) | `15.0 ns` (66.7 MHz) | `-5.0 ns` | `-25.0%` | OpenLane 2 config |
| **Setup WNS (`nom_tt_025C_1v80`)** | `0.0 ns` | `0.0 ns` | `0.0 ns` | `0.0%` | `54-openroad-stapostpnr` |
| **Worst Setup Slack (`nom_tt_025C_1v80`)** | `+6.141 ns` | `+3.940 ns` | `-2.201 ns` | `-35.8%` | `ws.max.rpt` |
| **Achieved `Fmax` (`nom_tt_025C_1v80`)** | **`72.15 MHz`** | **`90.42 MHz`** | **`+18.27 MHz`** | **`+25.3%`** | Critical path `13.859 ns` → `11.060 ns` |
| **Setup WNS (`max_ss_100C_1v60`)** | `-4.012 ns` | `-1.257 ns` | `+2.755 ns` | `+68.7%` | `54-openroad-stapostpnr` |
| **Achieved `Fmax` (`max_ss_100C_1v60`)** | **`41.65 MHz`** | **`61.51 MHz`** | **`+19.86 MHz`** | **`+47.7%`** | Critical path `24.012 ns` → `16.257 ns` |
| **Hold WNS (`nom_tt_025C_1v80`)** | `0.0 ns` | `0.0 ns` | `0.0 ns` | `0.0%` | `wns.min.rpt` |
| **Total Cell Count (incl. 2 SRAMs)** | `8,759` | `11,006` | `+2,247` | `+25.7%` | `06-yosys-synthesis/reports/stat.rpt` |
| **Standard-Cell Area** | `110,263.25 µm²` | `127,220.76 µm²` | `+16,957.51 µm²` | `+15.4%` | `06-yosys-synthesis/reports/stat.rpt` |
| **SRAM Macro Area (2× 2 KiB)** | `569,076.95 µm²` | `569,076.95 µm²` | `0.0 µm²` | `0.0%` | `683.1 × 416.54 µm` per macro |
| **Die Area** | `1.980 mm²` (`1650×1200`) | `1.705 mm²` (`1550×1100`) | `-0.275 mm²` | **`-13.9%`** | Floorplan `DIE_AREA` |
| **Total Power (`nom_tt_025C_1v80`)** | `10.547 mW` (@ 50 MHz) | `13.879 mW` (@ 66.7 MHz) | `+3.332 mW` | `+31.6%` | `0.211` → `0.208 mW/MHz` |
| **Leakage Power (`nom_tt_025C_1v80`)** | `71.05 µW` | `71.04 µW` | `-0.01 µW` | `-0.01%` | `power.rpt` |
| **TritonRoute Routing DRC** | `0` violations | `0` violations | `0` | `0.0%` | `46-checker-trdrc` |
| **KLayout GDSII Stream-Out** | Not run | **`38,222,872` bytes (`36.45 MB`)** | — | — | `57-klayout-streamout/rv32i_soc_top.gds` |
