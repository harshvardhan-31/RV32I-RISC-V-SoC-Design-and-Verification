# Spike and Sail Reference Model Differential Verification

## 1. Purpose
This framework provides automated differential verification between the synthesizable RV32I SoC RTL and golden reference models (Spike ISS and Sail RISC-V).

## 2. Framework Architecture
```
verification/iss/
|-- README.md
|-- spike_config.md             # Spike configuration flags and execution manual
|-- sail_config.md              # Sail formal model configuration and execution manual
|-- comparison_schema.json      # JSON schema for instruction retirement trace records
|-- memory_image_converter.py   # Converts ELF/binary into hex formats for IMEM & DMEM
|-- trace_parser.py             # Parses Spike/Sail log commits and RTL trace records
|-- reference_runner.py         # Executes golden ISS and logs commits
`-- differential_checker.py     # Compares execution traces step-by-step
```

## 3. Usage
```bash
# 1. Convert ELF to hex images
python verification/iss/memory_image_converter.py test.elf --output-imem imem.hex --output-dmem dmem.hex

# 2. Run Reference ISS (Spike)
python verification/iss/reference_runner.py --iss spike --elf test.elf --log spike.log

# 3. Compare RTL and ISS traces
python verification/iss/differential_checker.py --dut-trace dut_trace.json --ref-trace spike.log --report diff_report.md
```
