# 8-Cell Memory Project

This folder contains a smaller Verilog memory project built from 8 `MemoryCell` instances.

## Project structure

- `src/MemoryCell.v` - one-bit memory cell with clocked write enable and select.
- `src/Memory8.v` - 8-cell single-bit memory built from 8 `MemoryCell` instances.
- `tb/tb_Memory8.v` - testbench for writing and reading a few memory addresses.
- `README.md` - this file.

## How it works

`Memory8` uses a 3-bit address input to choose one of 8 memory cells. Each cell stores one bit.

- `clk` - clock input.
- `we` - global write enable.
- `addr` - selects one of 8 cells.
- `d_in` - value written into the selected cell when `we` is high.
- `q_out` - reads the value from the selected cell.

## Simulation

From `c:\Users\HP\Documents\Verilog\memory_8cell` run:

```powershell
iverilog -o memory_8cell.vvp tb/tb_Memory8.v src/Memory8.v src/MemoryCell.v
vvp memory_8cell.vvp
```

This produces:

- `memory_8cell.vvp` — simulation executable.
- `memory_8cell.vcd` — waveform file for GTKWave and other VCD viewers.

## Visualization

The generated schematic images are in `diagrams/Memory8/`:

- `diagrams/Memory8/memory8_rtl.png`
- `diagrams/Memory8/memory8_gate.png`

For a clean RTL or gate-level schematic, use Yosys and Graphviz:

```powershell
& "C:\Users\HP\Documents\downloads\oss-cad-suite\environment.ps1"
& "C:\Users\HP\Documents\downloads\oss-cad-suite\bin\yosys.exe" -p "read_verilog src/MemoryCell.v src/Memory8.v; hierarchy -top Memory8; proc; show -format png -prefix memory8_rtl -stretch Memory8; opt; techmap; abc -g AND,OR,XOR,NAND,NOR; show -format png -prefix memory8_gate -stretch Memory8"
```

Then open `memory8_rtl.png` or `memory8_gate.png`.
