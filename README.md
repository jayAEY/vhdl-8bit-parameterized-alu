# 🎛️ Parameterized VHDL 8-Bit ALU

A parameterized **8-bit Arithmetic Logic Unit (ALU)** implemented in VHDL for a **Terasic DE10-Lite FPGA** (Intel MAX 10), adapted from a digital systems lab and expanded from a 4-operation `miniALU` template to support 8 logic and arithmetic operations alongside a self-contained ModelSim testbench.

---

## 🚀 Features

* **8 Operations:** Selected via a 3-bit `opcode` covering bitwise logic, unsigned arithmetic, and signed Two's Complement arithmetic.
* **Carry & Overflow Detection:** Uses bit-extended `unsigned` and `signed` signals (`N+1` bits) to detect unsigned carry/borrow (`y_unsigned(N)`) and signed Two's Complement overflow (`y_signed(N) xor y_signed(N-1)`) on `c_out`.
* **Parameterized Bit Width:** Scalable via a top-level `N` generic (`N : integer := 8` by default).

---

## ⚙️ Opcode Map

| Operation | Opcode | Type | `c_out` Flag Behavior |
| :--- | :---: | :---: | :--- |
| **Logical NOT** (`NOT a`) | `000` | Logic | `'0'` |
| **Logical AND** (`a AND b`) | `001` | Logic | `'0'` |
| **Logical OR** (`a OR b`) | `010` | Logic | `'0'` |
| **Logical XOR** (`a XOR b`) | `011` | Logic | `'0'` |
| **Unsigned ADD** (`a + b`) | `100` | Arithmetic | Unsigned Carry-Out |
| **Unsigned SUB** (`a - b`) | `101` | Arithmetic | Unsigned Borrow |
| **Signed ADD** (`a + b`) | `110` | Arithmetic | Two's Complement Overflow |
| **Signed SUB** (`a - b`) | `111` | Arithmetic | Two's Complement Overflow |

---

## 📂 Repository Structure

* `alu.vhd` — Parameterized combinational ALU supporting 8 logic and arithmetic operations.
* `tb/alu_tb.vhd` — ModelSim testbench stepping through all 8 opcodes and boundary carry/overflow conditions.
* `docs/alu_tb_waveform.png` — ModelSim simulation waveform verifying logic results and carry/overflow flags across all 8 opcodes.

---

## 🔬 Verification & Testing

### 💻 ModelSim Simulation (`tb/alu_tb.vhd`)

* Replaced separate Quartus `.vwf` files with a unified VHDL testbench (`tb/alu_tb.vhd`) verifying all 8 opcodes in a single `80 ns` simulation run.
* Tested bitwise operations (`000`–`011`) as well as boundary overflow/borrow cases (`255 + 1`, `0 - 1`, `+127 + 1`, and `-128 - 1`) to confirm `c_out` triggers properly.

![ModelSim ALU Waveform](docs/alu_tb_waveform.png)

### 🛠️ Hardware Testing (Terasic DE10-Lite)

* Synthesized and programmed onto a **Terasic DE10-Lite FPGA board (Intel MAX 10)** using **Intel Quartus Prime**.
* Configured with `N => 4` for physical I/O testing so both operands (`a`, `b`), the 3-bit `opcode`, the 4-bit result (`y`), and `c_out` map directly to onboard slide switches, pushbuttons, and LEDs.

### FPGA Pin Assignments (`N = 4` Hardware Test)

| Port | Hardware | Description |
| :--- | :--- | :--- |
| **`a[3:0]`** | `SW[3:0]` | 4-Bit Input A |
| **`b[3:0]`** | `SW[7:4]` | 4-Bit Input B |
| **`opcode[1:0]`** | `SW[9:8]` | Opcode Bits 0–1 |
| **`opcode[2]`** | `KEY[0]` | Opcode Bit 2 |
| **`y[3:0]`** | `LEDR[3:0]` | 4-Bit Result Output Y |
| **`c_out`** | `LEDR[9]` | Carry / Overflow Flag |
