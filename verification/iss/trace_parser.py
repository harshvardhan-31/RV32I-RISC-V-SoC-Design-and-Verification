#!/usr/bin/env python3
"""
Trace Parser
Parses Spike commit logs and RTL JSON trace records into unified retirement objects.
"""

import sys
import os
import re
import json

class TraceRecord:
    def __init__(self, pc=0, instr=0, rd=0, rd_data=0, reg_write=False, mem_write=False, mem_addr=0, mem_data=0):
        self.pc = pc
        self.instr = instr
        self.rd = rd
        self.rd_data = rd_data
        self.reg_write = reg_write
        self.mem_write = mem_write
        self.mem_addr = mem_addr
        self.mem_data = mem_data

    def to_dict(self):
        return {
            "pc": f"0x{self.pc:08x}",
            "instr": f"0x{self.instr:08x}",
            "rd": self.rd,
            "rd_data": f"0x{self.rd_data:08x}",
            "reg_write": self.reg_write,
            "mem_write": self.mem_write,
            "mem_addr": f"0x{self.mem_addr:08x}",
            "mem_data": f"0x{self.mem_data:08x}"
        }

def parse_spike_log(log_path):
    """
    Parses Spike --log-commits lines:
    core   0: 0x00000004 (0x02000093) x1 0x00000020
    """
    records = []
    if not os.path.isfile(log_path):
        return records

    pattern = re.compile(r'core\s+\d+:\s+(?:\d+\s+)?0x([0-9a-fA-F]+)\s+\(0x([0-9a-fA-F]+)\)(?:\s+x\s*(\d+)\s+0x([0-9a-fA-F]+))?')
    with open(log_path, 'r', encoding='utf-8', errors='ignore') as f:
        for line in f:
            match = pattern.search(line)
            if match:
                pc = int(match.group(1), 16)
                instr = int(match.group(2), 16)
                rec = TraceRecord(pc=pc, instr=instr)
                if match.group(3) and match.group(4):
                    rec.rd = int(match.group(3))
                    rec.rd_data = int(match.group(4), 16)
                    rec.reg_write = (rec.rd != 0)
                if rec.reg_write:
                    records.append(rec)
    return records

def parse_dut_json_log(log_path):
    records = []
    if not os.path.isfile(log_path):
        return records

    with open(log_path, 'r', encoding='utf-8', errors='ignore') as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                data = json.loads(line)
                pc_val = data.get("pc", 0)
                instr_val = data.get("instr", 0)
                rec = TraceRecord(
                    pc=int(pc_val, 16) if isinstance(pc_val, str) else pc_val,
                    instr=int(instr_val, 16) if isinstance(instr_val, str) else instr_val,
                    rd=data.get("rd", 0),
                    rd_data=int(data["rd_data"], 16) if isinstance(data.get("rd_data"), str) else data.get("rd_data", 0),
                    reg_write=data.get("reg_write", False),
                    mem_write=data.get("mem_write", False),
                    mem_addr=int(data["mem_addr"], 16) if isinstance(data.get("mem_addr"), str) else data.get("mem_addr", 0),
                    mem_data=int(data["mem_data"], 16) if isinstance(data.get("mem_data"), str) else data.get("mem_data", 0)
                )
                records.append(rec)
            except Exception:
                pass
    return records
