# VHDL Datapath Components – Ripple-Carry Adders

This repository contains VHDL implementations of ripple-carry adders (RCA) developed as part of the **Digital Systems Electronics** laboratory activities at Politecnico di Torino.  
All designs are structural and intended for FPGA implementation on the **Intel/Altera DE1-SoC** board.

---

## 📁 Folder Structure

### **`RCA4bit/`**
Structural implementation of a **4-bit sequential Ripple-Carry Adder**, with:
- full-adder blocks instantiated structurally  
- registered inputs and outputs  
- support for signed 2’s-complement arithmetic  
- overflow detection logic  

(Reference: Lab #3, Section 1 — 4-bit Sequential RCA)

### **`64-bit-rca/`**
Structural implementation of a **64-bit Ripple-Carry Adder**, used to evaluate timing performance (fmax) and critical paths on FPGA synthesis results.

(Reference: Lab #3, Section 3 — 64-bit RCA)

---

## 🛠 Tools Used
- Quartus Prime Lite  
- ModelSim / QuestaSim  
- DE1-SoC FPGA (Cyclone V)

---

## 📄 Laboratory Text
The original Lab #3 document (Datapath Elements) is **not included** in this repository due to copyright restrictions.  
A personal copy is stored locally.

---

## 📌 Notes
These VHDL files represent my personal implementations and are provided for educational and reference use.
