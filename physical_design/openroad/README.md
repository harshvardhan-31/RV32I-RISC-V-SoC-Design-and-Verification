# OpenROAD Physical Design Directory

## 1. Directory Structure
```
physical_design/openroad/
|-- config.mk            # Flow configuration parameters for OpenROAD-flow-scripts
|-- README.md            # Execution manual and stage details
`-- scripts/
    |-- floorplan.tcl    # Die/core sizing, pin placement, and PDN generation
    |-- placement.tcl    # Global placement, optimization, and detailed placement
    |-- cts.tcl          # Clock tree synthesis and skew optimization
    |-- routing.tcl      # Global and detailed routing (TritonRoute)
    `-- final_reports.tcl# Parasitic SPEF extraction, GDSII export, and metric summaries
```

## 2. Tool Dependencies
* OpenROAD (OpenROAD-flow-scripts pinned release)
* SkyWater SKY130 PDK (`sky130_fd_sc_hd` library)
