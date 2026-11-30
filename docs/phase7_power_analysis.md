# Phase 7 Power Analysis and Energy Optimization

## 1. Power Analysis Methodology
Power dissipation in the SkyWater SKY130 (130nm) technology consists of:
1. **Static / Leakage Power**: Subthreshold and gate oxide leakage across standard cells and memory arrays.
2. **Internal Power**: Power consumed during charging/discharging internal parasitic capacitances inside standard cells during switching.
3. **Switching Power**: Power dissipated charging external net capacitances on interconnects and routing wires ($P_{sw} = \frac{1}{2} C V_{DD}^2 f \alpha$).

---

## 2. Activity Annotation and Workload Profiles
Power estimation requires dynamic switching activity ($\alpha$) extracted from simulation:
* **Workload 1 (Compute Heavy)**: Tight arithmetic and logical loops in `programs/phase5/p5_01_arith_boundary.S`.
* **Workload 2 (Memory Intensive)**: Continuous load/store traffic in `programs/phase5/p5_13_byte_halfword_load_store.S`.
* **Workload 3 (Peripheral Traffic)**: Active UART transmit and SPI burst transfers.
* **Workload 4 (Idle / Quiescent)**: Processor waiting on Timer compare match or interrupt.

---

## 3. Power Optimization Strategies
1. **Pipeline Stall Power Suppression**:
   During load-use stalls, clock-enable signals freeze IF and ID stages, eliminating unnecessary dynamic switching.
2. **Peripheral Bus Clock Optimization**:
   Peripherals only evaluate bus writes when their specific chip-select bit is asserted.
3. **Data Bus Quiescence**:
   Read data from unselected slaves is driven to zero, preventing spurious bus toggling.
