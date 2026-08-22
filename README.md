# 32-bit-RCA-vs-CLA-Timing-Analysis
Design and static timing analysis of 32-bit Ripple Carry Adder (RCA) and Carry Lookahead Adder (CLA) using Verilog and Xilinx Vivado, with performance comparison based on key timing metrics

## Objectives

* Design 32-bit RCA and CLA using Verilog.
* Verify functional correctness through simulation.
* Perform synthesis and Static Timing Analysis using Vivado.
* Compare setup and hold timing performance.

## Tools Used

* Verilog HDL
* AMD/Xilinx Vivado

## Timing Analysis Results

| Metric                 | 32-bit RCA | 32-bit CLA |
| ---------------------- | ---------: | ---------: |
| **WNS**                |  -4.048 ns |  +0.800 ns |
| **TNS**                | -36.219 ns |   0.000 ns |
| **WHS**                |  +1.951 ns |  +1.951 ns |
| **THS**                |   0.000 ns |   0.000 ns |
| **Setup Failures**     |         15 |          0 |
| **Hold Failures**      |          0 |          0 |
| **Timing Constraints** |    Not Met |        Met |

## Key Observation

The **CLA achieves better setup timing performance** than the RCA due to its lookahead-based carry generation.

* RCA: **WNS = -4.048 ns**, indicating setup timing violations.
* CLA: **WNS = +0.800 ns**, with all setup constraints satisfied.
* CLA improves WNS by **4.848 ns** compared with RCA.
* Both architectures show **no hold timing violations**.

## Project Structure

```text
32-bit-RCA-vs-CLA-Timing-Analysis/
│
├── README.md
├── fulladder.v
├── rca32.v
├── rcatb.v
├── cla32.v
├── clatb.v
├── constraint.xdc
├── simulation_result.png
├── timing_analysis_RCA.jpeg
└── timing_analysis_CLA.jpeg
```



## Conclusion

The timing analysis demonstrates that the **32-bit CLA provides significantly better setup timing performance than the RCA** under the applied constraints, while both designs satisfy the analyzed hold requirements.
