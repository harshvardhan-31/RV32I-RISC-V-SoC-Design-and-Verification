# Yosys Synthesis Directory

## 1. Directory Structure
```
synthesis/yosys/
|-- rtl_sources.f       # Explicit list of SystemVerilog source files
|-- synth_generic.ys    # Generic technology-independent synthesis script
|-- synth_sky130.ys     # SkyWater SKY130 technology mapping script
|-- synth.ys            # Default synthesis entry script
`-- memory_mapping.md   # Analysis of 128 KiB memory array inference
```

## 2. Execution
```bash
# Run generic synthesis
yosys -s synthesis/yosys/synth_generic.ys -l reports/synthesis/generic/synth.log

# Run SKY130 technology mapping
yosys -s synthesis/yosys/synth_sky130.ys -l reports/synthesis/sky130/synth.log
```
