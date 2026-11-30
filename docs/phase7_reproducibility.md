# Phase 7 Reproducibility and Execution Guide

## 1. Environment Setup

To execute the complete physical design flow in a Linux / WSL2 environment:

```bash
# 1. Clone the repository
git clone https://github.com/harshvardhan-31/RV32I-RISC-V-SoC-Design-and-Verification.git
cd RV32I-RISC-V-SoC-Design-and-Verification
git checkout feat/phase7

# 2. Run Preflight Tool Check
bash scripts/run_phase7_precheck.sh

# 3. Execute Complete Phase 7 Optimization Pipeline
bash scripts/run_phase7_final_signoff.sh
```

## 2. Docker / Container Execution
An OpenROAD-flow-scripts container can be used directly:
```bash
docker run -it -v $(pwd):/workspace openroad/orfs:latest
cd /workspace
make phase7_all
```
