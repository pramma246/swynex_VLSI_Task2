# SWYNEX VLSI INTERNSHIP – TASK 02
## Digital Controller – RTL Design and Functional Verification

## 1. Project Overview

This project implements a synchronous digital controller using Verilog HDL and verifies its functionality through a testbench.

The controller performs an AND operation on two input signals when enable is HIGH. It also supports synchronous reset and retains its previous output when enable is LOW.

## 2. Design Specifications

| Parameter | Description |
|---|---|
| Module Name | digital_controller |
| Clock | Positive Edge Triggered |
| Reset Type | Synchronous Reset |
| Enable | Active HIGH |
| Logic Operation | AND |
| Inputs | clk, reset, enable, input_a, input_b |
| Output | y |
| HDL | Verilog |

## 3. Input Signal Description

| Signal | Direction | Width | Description |
|---|---|---|---|
| clk | Input | 1 bit | Clock signal |
| reset | Input | 1 bit | Synchronous reset |
| enable | Input | 1 bit | Enables the logic operation |
| input_a | Input | 1 bit | First logic input |
| input_b | Input | 1 bit | Second logic input |
| y | Output | 1 bit | Registered output |

## 4. Functional Truth Table

| Reset | Enable | Input A | Input B | Output Y |
|---|---|---|---|---|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | Previous Y |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

**Note:** All output changes occur at the rising edge of the clock.

## 5. RTL Design Logic

The controller follows the priority below:

1. If reset is HIGH, output becomes 0.
2. If reset is LOW and enable is HIGH, output becomes input_a AND input_b.
3. If both reset and enable are LOW, the previous output is retained.

### Verilog Implementation

```verilog
module digital_controller (
    input clk,
    input reset,
    input enable,
    input input_a,
    input input_b,
    output reg y
);

always @(posedge clk)
begin
    if (reset)
        y <= 1'b0;
    else if (enable)
        y <= input_a & input_b;
end

endmodule
```

## 6. Testbench Input Pattern

A total of 16 test cases were applied.

| Test Case | Reset | Enable | Input A | Input B |
|---|---:|---:|---:|---:|
| T01 | 0 | 0 | 0 | 0 |
| T02 | 0 | 0 | 0 | 1 |
| T03 | 0 | 0 | 1 | 0 |
| T04 | 0 | 0 | 1 | 1 |
| T05 | 0 | 1 | 0 | 0 |
| T06 | 0 | 1 | 0 | 1 |
| T07 | 0 | 1 | 1 | 0 |
| T08 | 0 | 1 | 1 | 1 |
| T09 | 1 | 0 | 0 | 0 |
| T10 | 1 | 0 | 0 | 1 |
| T11 | 1 | 0 | 1 | 0 |
| T12 | 1 | 0 | 1 | 1 |
| T13 | 1 | 1 | 0 | 0 |
| T14 | 1 | 1 | 0 | 1 |
| T15 | 1 | 1 | 1 | 0 |
| T16 | 1 | 1 | 1 | 1 |

## 7. Simulation Results

The following results were observed in the EDA Playground simulation.

| Test Case | Expected | Actual | Status |
|---|---:|---:|---|
| T01 | 0 | 0 | PASS |
| T02 | 0 | 0 | PASS |
| T03 | 0 | 0 | PASS |
| T04 | 0 | 0 | PASS |
| T05 | 0 | 0 | PASS |
| T06 | 0 | 0 | PASS |
| T07 | 0 | 0 | PASS |
| T08 | 1 | 1 | PASS |
| T09 | 0 | 0 | PASS |
| T10 | 0 | 0 | PASS |
| T11 | 0 | 0 | PASS |
| T12 | 0 | 0 | PASS |
| T13 | 0 | 0 | PASS |
| T14 | 0 | 0 | PASS |
| T15 | 0 | 0 | PASS |
| T16 | 0 | 0 | PASS |

### Verification Summary

| Metric | Result |
|---|---:|
| Total Test Cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Pass Percentage | 100% |
| Simulation Status | SUCCESS |

## 8. Tools and Technologies

- Verilog HDL
- Icarus Verilog 12.0
- EDA Playground
- Visual Studio Code
- Windows PowerShell

## 9. Project Structure

```text
swynex_VLSI_Task02/
│
├── design.sv
├── testbench.sv
└── README.md
```

## 10. Learning Outcomes

Through this project, I gained practical experience in:

- RTL design using Verilog HDL.
- Synchronous reset implementation.
- Enable-controlled logic.
- Positive-edge triggered sequential circuits.
- Testbench development.
- Functional simulation and debugging.
- Analysing PASS/FAIL results.

## 11. Author

**S. Pramma Sakthi**

B.Tech – Electronics and Communication Engineering

**Internship:** Swynex VLSI Design Internship

---

*Building strong fundamentals in RTL Design and Functional Verification, one project at a time.*
