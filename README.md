# 🧠 Simple RISC Processor – RTL to GDS ASIC Flow

This project demonstrates the complete ASIC design flow of a Simple RISC Processor from RTL design to Physical Design using industry-standard tools.

---

## 🚀 Project Overview

- Design: `simple_risc_proc`
- Modules:
  - ALU
  - Control Unit
  - Register Bank
- Tools Used:
  - Vivado (Simulation)
  - Yosys (Synthesis)
  - OpenROAD (Physical Design)

---

## 📌 Flow Summary

| Week | Stage | Description |
|------|------|-------------|
| Week 1 | RTL Design | Verilog design & simulation |
| Week 2 | Synthesis | Gate-level netlist using Yosys |
| Week 3 | Physical Design | Placement, Routing, Timing |
| Week 4 | Comparison | Timing comparison (100 MHz vs 50 MHz) |

---

## 🟢 Week 1: RTL Simulation (Vivado)

- Designed all modules in Verilog
- Verified functionality using simulation

### 📸 Output:
![RTL Simulation](week1_rtl/images/vivado_waveform.png)

✔ RTL verified successfully

---

## 🔵 Week 2: Synthesis (Yosys)

- Generated gate-level netlist (`synth_final.v`)
- Technology mapping completed

### 📊 Results:
- Total Cells: **200**
- Flip-Flops (DFF): **32**
- MUX: **54**

### 📸 Output:
![Yosys Output](week2_synthesis/images/yosys_output.png)

✔ Synthesis completed successfully

---

## 🟡 Week 3: Physical Design (OpenROAD)

- Floorplanning
- Placement
- Routing
- Timing Analysis

### 📊 Results (100 MHz):
- Clock Period: **10 ns**
- Slack: **+9.38 ns (MET)**

### 📸 Output:
![Week3 Slack](week3_physical/images/week3_slack.png)

✔ Timing constraints satisfied

---

## 🔴 Week 4: Timing Comparison

- Reduced clock frequency to 50 MHz

### 📊 Results (50 MHz):
- Clock Period: **20 ns**
- Slack: **+19.38 ns (MET)**

### 📸 Output:
![Week4 Slack](week4_comparison/images/week4_slack.png)

---

## 📈 Comparison

| Metric | 100 MHz | 50 MHz |
|------|--------|--------|
| Clock Period | 10 ns | 20 ns |
| Slack | +9.38 ns | +19.38 ns |
| Timing Status | MET | MET |

---

## 🔍 Analysis

- Increasing clock period improves timing margin
- Slack increases as frequency decreases
- No timing violations observed

---

## 🧠 Conclusion

The design meets timing requirements at both 100 MHz and 50 MHz.  
Lower frequency improves timing reliability, demonstrating the trade-off between performance and timing.

---

## 🛠️ How to Run

```bash
docker run -it -v <project_path>:/workspace silimate/openroad
cd /workspace
chmod +x run.sh
./run.sh
