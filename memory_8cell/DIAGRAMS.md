# Memory8 Diagram Guide

This project is intentionally smaller than the previous 36-cell design to make gate-level diagrams easier to read.

## Recommended diagrams

- `memory8_rtl.png` — RTL schematic for the full `Memory8` module.
- `memory8_gate.png` — Gate-level schematic after `techmap` and `abc` mapping.

## How to generate

### RTL schematic

```sh
read_verilog src/MemoryCell.v src/Memory8.v
hierarchy -top Memory8
proc
show -format png -prefix memory8_rtl -stretch Memory8
```

### Gate-level schematic

```sh
read_verilog src/MemoryCell.v src/Memory8.v
hierarchy -top Memory8
proc
opt
techmap
abc -g AND,OR,XOR,NAND,NOR
show -format png -prefix memory8_gate -stretch Memory8
```

## Why 8 cells is better

- `Memory8` uses only 8 cells and a 3-bit address.
- The gate graph is much smaller than a 36-cell design.
- This is a cleaner practical size for schematic review.

## File layout

- `src/MemoryCell.v`
- `src/Memory8.v`
- `tb/tb_Memory8.v`
- `README.md`
- `DIAGRAMS.md`
