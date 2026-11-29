# Phase 6 Floorplanning and Power Planning

## 1. Floorplan Architecture
* **Die / Core Aspect Ratio**: 1.0 (Square)
* **Core Margin**: 20 µm spacing from die edge to core boundary
* **Target Utilization**: 45% (allows sufficient routing channels and buffer insertion during CTS and timing repair)

## 2. Power Distribution Network (PDN)
* **Power Nets**: `VDD` (1.8V nominal core power), `VSS` (ground)
* **Standard Cell Rails**: Implemented on `met1` (minimum resistance, direct tap to standard cells)
* **Power Straps**:
  * Vertical straps on `met4` (width: 1.6 µm, pitch: 40 µm)
  * Horizontal straps on `met5` (width: 1.6 µm, pitch: 40 µm)
  * Low resistance inter-metal vias connecting met1 rails to met4/met5 grids.

## 3. I/O Pin Placement
* Pin layers: `met2` (vertical edges) and `met3` (horizontal edges)
* Clock pin `clk_i` placed centrally on the bottom core edge to minimize global clock tree latency.
