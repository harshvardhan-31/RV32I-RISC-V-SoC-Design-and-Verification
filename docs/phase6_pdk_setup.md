# Phase 6 SkyWater SKY130 PDK Setup Guide

## 1. Overview
The physical design flow targets the open-source **SkyWater SKY130 130nm CMOS PDK** using the high-density standard cell library (`sky130_fd_sc_hd`).

---

## 2. Installation via Volare / Open_PDKs

The recommended method to install and pin the official SkyWater SKY130 PDK is via `volare`:

```bash
# 1. Install Volare PDK Manager
pip3 install --upgrade volare

# 2. Set PDK Root directory
export PDK_ROOT=/usr/local/share/pdk
sudo mkdir -p $PDK_ROOT
sudo chown -R $USER:$USER $PDK_ROOT

# 3. Pull and enable pinned SKY130 release
# Pinned version: 0fe599b2afb6708d281543108caf8310912f54af
volare enable --pdk sky130 0fe599b2afb6708d281543108caf8310912f54af
```

---

## 3. Directory Layout Verification
Verify the presence of the following collateral:
* Standard Cell Liberty: `$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib`
* Standard Cell LEF: `$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/lef/sky130_fd_sc_hd.tlef`
* Standard Cell GDS: `$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/gds/sky130_fd_sc_hd.gds`
* Magic DRC Deck: `$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc`
* Netgen LVS Setup: `$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl`
