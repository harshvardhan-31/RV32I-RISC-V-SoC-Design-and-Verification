# Phase 6 Placement and Congestion Analysis

## 1. Placement Stages
1. **Global Placement**:
   - Uses OpenROAD RePLace analytic placement engine.
   - Target placement density: 0.55.
   - Pad left/right margins: 2 sites.
2. **Timing-Driven Optimization**:
   - High fanout net buffering.
   - Tie-high / tie-low cell insertion (`sky130_fd_sc_hd__conb_1`).
3. **Detailed Placement**:
   - Legalizes all standard-cell placements onto discrete `unithd` sites.
   - Enforces cell abutment rules, well-tap cell spacing (max 14 µm separation), and antenna diode insertion.
