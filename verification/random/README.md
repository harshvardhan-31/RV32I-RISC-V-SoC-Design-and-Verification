# Constrained-Random RV32I Instruction Verification Framework

## 1. Overview
This directory implements a constrained-random instruction generator for verifying data hazards, forwarding paths, pipeline bubbles, control-flow redirects, and memory operations on the RV32I SoC.

## 2. Directory Structure
```
verification/random/
|-- README.md
|-- instruction_constraints.yaml  # Instruction weights, dependency probabilities, and address boundaries
|-- seed_manifest.json            # Deterministic test regression seeds (100 default seeds)
|-- random_program_generator.py   # Synthesizable legal assembly generator
|-- random_test_runner.py         # Regression orchestrator across seeds
`-- random_test_checker.py        # Compares regression outputs and generates summary reports
```

## 3. Seed Reproducibility
Every test run is deterministic based on an integer seed.
To regenerate or debug a specific seed:
```bash
python verification/random/random_program_generator.py --seed 12345 --num-instr 500 --output test_12345.S
```

To run the standard 100-seed regression:
```bash
python verification/random/random_test_runner.py --manifest verification/random/seed_manifest.json
```
