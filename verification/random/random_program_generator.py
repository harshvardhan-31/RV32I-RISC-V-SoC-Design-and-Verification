#!/usr/bin/env python3
"""
Constrained-Random RV32I Assembly Program Generator
Generates legal, synthesizable RISC-V assembly programs with controlled RAW hazards,
load-use dependencies, and bounded control flow.
"""

import sys
import os
import argparse
import random

R_TYPE_OPS = ["add", "sub", "and", "or", "xor", "sll", "srl", "sra", "slt", "sltu"]
I_TYPE_OPS = ["addi", "andi", "ori", "xori", "slti", "sltiu", "slli", "srli", "srai"]
LOAD_OPS   = ["lw", "lh", "lhu", "lb", "lbu"]
STORE_OPS  = ["sw", "sh", "sb"]
BRANCH_OPS = ["beq", "bne", "blt", "bge", "bltu", "bgeu"]

def generate_random_program(seed, num_instructions, output_path):
    random.seed(seed)
    
    lines = []
    lines.append("/* Auto-generated constrained-random RV32I program */")
    lines.append(f"/* Seed: {seed}, Instructions: {num_instructions} */")
    lines.append(".section .text.init")
    lines.append(".globl _start")
    lines.append("_start:")
    
    # 1. Initialize pointer registers
    lines.append("    /* Setup stack and data base pointers */")
    lines.append("    lui   sp, 0x10008")
    lines.append("    addi  sp, sp, 0")
    lines.append("    lui   s0, 0x10000")
    lines.append("    addi  s0, s0, 0")
    lines.append("    /* Initialize general purpose registers */")
    for r in range(1, 32):
        if r not in [2, 8]: # keep sp (x2) and s0 (x8)
            imm = random.randint(-2048, 2047)
            lines.append(f"    addi  x{r}, x0, {imm}")
            
    # 2. Main instruction stream
    recent_rds = [1, 3, 4, 5]
    branch_count = 0
    
    for i in range(num_instructions):
        # Choose instruction category
        cat_roll = random.random()
        
        # 40% chance of introducing RAW hazard by reading a recently written register
        use_raw = (random.random() < 0.40 and len(recent_rds) > 0)
        
        if cat_roll < 0.40:
            # R-type
            op = random.choice(R_TYPE_OPS)
            rd = random.randint(1, 31)
            rs1 = random.choice(recent_rds) if use_raw else random.randint(0, 31)
            rs2 = random.randint(0, 31)
            if op in ["sll", "srl", "sra"]:
                # shift amount in rs2[4:0]
                lines.append(f"    {op:<6} x{rd}, x{rs1}, x{rs2}")
            else:
                lines.append(f"    {op:<6} x{rd}, x{rs1}, x{rs2}")
            recent_rds.append(rd)
            if len(recent_rds) > 5:
                recent_rds.pop(0)
                
        elif cat_roll < 0.70:
            # I-type
            op = random.choice(I_TYPE_OPS)
            rd = random.randint(1, 31)
            rs1 = random.choice(recent_rds) if use_raw else random.randint(0, 31)
            if op in ["slli", "srli", "srai"]:
                shamt = random.randint(0, 31)
                lines.append(f"    {op:<6} x{rd}, x{rs1}, {shamt}")
            else:
                imm = random.randint(-2048, 2047)
                lines.append(f"    {op:<6} x{rd}, x{rs1}, {imm}")
            recent_rds.append(rd)
            if len(recent_rds) > 5:
                recent_rds.pop(0)
                
        elif cat_roll < 0.85:
            # Memory store/load
            is_store = (random.random() < 0.5)
            offset = (random.randint(0, 255) * 4) # natural 4-byte alignment
            if is_store:
                op = random.choice(STORE_OPS)
                rs2 = random.randint(0, 31)
                lines.append(f"    {op:<6} x{rs2}, {offset}(s0)")
            else:
                op = random.choice(LOAD_OPS)
                rd = random.randint(1, 31)
                lines.append(f"    {op:<6} x{rd}, {offset}(s0)")
                # Introduce load-use dependency
                if random.random() < 0.30:
                    lines.append(f"    addi  x{rd}, x{rd}, 1")
                recent_rds.append(rd)
                if len(recent_rds) > 5:
                    recent_rds.pop(0)
                    
        else:
            # Bounded forward branch
            branch_count += 1
            op = random.choice(BRANCH_OPS)
            rs1 = random.randint(0, 31)
            rs2 = random.randint(0, 31)
            lbl = f"fwd_lbl_{branch_count}"
            lines.append(f"    {op:<6} x{rs1}, x{rs2}, {lbl}")
            lines.append(f"    addi  x1, x1, 1") # conditionally skipped
            lines.append(f"{lbl}:")
            
    # Clean termination
    lines.append("    /* Program completion marker */")
    lines.append("    li    t0, 0x10008000")
    lines.append("    li    t1, 0x1")
    lines.append("    sw    t1, 0(t0)")
    lines.append("loop_end:")
    lines.append("    j     loop_end")
    lines.append("")
    
    os.makedirs(os.path.dirname(os.path.abspath(output_path)), exist_ok=True)
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("\n".join(lines))
    print(f"[RAND_GEN] Successfully generated seed {seed} ({num_instructions} instructions) -> {output_path}")

def main():
    parser = argparse.ArgumentParser(description="Constrained-Random RV32I Assembly Generator")
    parser.add_argument("--seed", type=int, default=42, help="Random integer seed")
    parser.add_argument("--num-instr", type=int, default=200, help="Number of instructions to generate")
    parser.add_argument("--output", default="random_test.s", help="Output assembly path")
    args = parser.parse_args()

    generate_random_program(args.seed, args.num_instr, args.output)

if __name__ == "__main__":
    main()
