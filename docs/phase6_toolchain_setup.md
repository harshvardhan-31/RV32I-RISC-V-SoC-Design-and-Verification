# Phase 6 Toolchain Setup Guide

## 1. Overview
This document specifies the exact installation and environment configuration for running the complete open-source ASIC synthesis and physical-design flow on Ubuntu 22.04 LTS or Windows Subsystem for Linux (WSL2).

---

## 2. Toolchain Dependencies

### 2.1 Yosys Open SYnthesis Suite
```bash
sudo apt-get update
sudo apt-get install -y build-essential clang bison flex libreadline-dev \
    gawk tcl-dev libffi-dev git graphviz xdot pkg-config python3 libboost-system-dev \
    libboost-python-dev libboost-filesystem-dev zlib1g-dev

git clone https://github.com/YosysHQ/yosys.git
cd yosys
git checkout yosys-0.36
make config-gcc
make -j$(nproc)
sudo make install
```

### 2.2 OpenROAD and OpenSTA
```bash
git clone --recursive https://github.com/The-OpenROAD-Project/OpenROAD.git
cd OpenROAD
git checkout 2023-11-20
./etc/DependencyInstaller.sh
mkdir build && cd build
cmake ..
make -j$(nproc)
sudo make install
```

### 2.3 Physical Verification (KLayout / Magic / Netgen)
```bash
sudo apt-get install -y klayout magic netgen
```
