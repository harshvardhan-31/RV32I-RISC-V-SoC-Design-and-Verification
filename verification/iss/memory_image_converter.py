#!/usr/bin/env python3
"""
Memory Image Converter
Converts raw binaries or disassembly into 32-bit hex words for Verilog $readmemh.
"""

import sys
import os
import argparse
import struct

def convert_bin_to_hex(bin_path, hex_path, pad_to_bytes=0):
    if not os.path.isfile(bin_path):
        print(f"Error: input file {bin_path} not found.")
        return False
    with open(bin_path, 'rb') as f:
        data = f.read()
    
    # Pad to multiple of 4 bytes
    rem = len(data) % 4
    if rem != 0:
        data += b'\x00' * (4 - rem)
        
    words = []
    for i in range(0, len(data), 4):
        # Little-endian 32-bit word
        word = struct.unpack('<I', data[i:i+4])[0]
        words.append(f"{word:08x}")
        
    if pad_to_bytes > len(data):
        pad_words = (pad_to_bytes - len(data)) // 4
        words.extend(["00000000"] * pad_words)
        
    os.makedirs(os.path.dirname(os.path.abspath(hex_path)), exist_ok=True)
    with open(hex_path, 'w') as f:
        for w in words:
            f.write(f"{w}\n")
    print(f"Converted {len(data)} bytes ({len(words)} words) -> {hex_path}")
    return True

def main():
    parser = argparse.ArgumentParser(description="Convert binary/ELF images to Verilog readmemh format.")
    parser.add_argument("input", help="Input binary or hex file")
    parser.add_argument("--output-imem", default="imem.hex", help="Output IMEM hex file")
    parser.add_argument("--output-dmem", default="dmem.hex", help="Output DMEM hex file")
    parser.add_argument("--pad-imem", type=int, default=65536, help="Pad IMEM size in bytes")
    args = parser.parse_args()

    convert_bin_to_hex(args.input, args.output_imem, pad_to_bytes=args.pad_imem)

if __name__ == "__main__":
    main()
