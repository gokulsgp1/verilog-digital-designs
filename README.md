# verilog-digital-designs

# Verilog Digital Designs

Hand-written RTL + self-checking testbenches, simulated & waveform-verified
on EDA Playground (Icarus Verilog).

## Modules
| Design | File | Status |
|--------|------|--------|
| 4-bit ALU (ADD/SUB/AND/OR) | `alu.v` | ✅ simulated |
| 4-bit sync counter | `counter.v` | 🔜 next |

## 4-bit ALU — Verification
Testbench drives `a`, `b`, `sel`; I read `y` off the waveform and checked
against hand-math:

| t (ns) | a | b | sel | op | y (wave) | hand-math | ✔ |
|--------|---|---|-----|----|----------|-----------|---|
| 0–10   | 5 | 3 | 0   | ADD| 8        | 5+3=8     | ✅ |
| 10–20  | 5 | 9 | 1   | SUB| c        | 5−9→borrow, mod16=12 | ✅ |
| 20–30  | a | f | 2   | AND| a        | A&F=A     | ✅ |

## Waveform
![ALU waveform](alu_waveform.png)

## How to run
