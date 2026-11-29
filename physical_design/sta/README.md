# OpenSTA Static Timing Analysis Directory

## 1. Directory Structure
```
physical_design/sta/
|-- README.md
|-- sta_pre_route.tcl     # Post-synthesis / pre-route timing analysis
|-- sta_post_route.tcl    # Post-route STA with extracted SPEF parasitics
`-- sta_reports.tcl       # Comprehensive reporting procedure (setup, hold, unconstrained, skew)
```

## 2. Usage
```bash
# Run Pre-Route STA
sta physical_design/sta/sta_pre_route.tcl

# Run Post-Route STA
sta physical_design/sta/sta_post_route.tcl
```
