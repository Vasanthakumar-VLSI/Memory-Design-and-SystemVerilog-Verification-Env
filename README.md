# Parameterized Memory Design with Class-Based SystemVerilog Verification

This repository showcases a production-style, structural Object-Oriented Programming (OOP) verification environment built from scratch in SystemVerilog. The layered architecture wraps a parameterized single-port memory core and implements Constrained-Random Verification (CRV), dynamic communication via mailboxes, verification checking using a Scoreboard reference model, and Functional Coverage closure.

---

## 🛠️ Verification Architecture Overview

The verification environment utilizes a highly modular, class-based layered framework to systematically segregate stimulus generation from physical signal-level driving.

```text
                               +------------------+
                               |    mem_gen       |  (Generates Random Transactions)
                               +--------+---------+
                                        |  (gen2bfm Mailbox)
                                        v
                               +------------------+
                               |    mem_bfm       |  (Drives Pins via Virtual Interface)
                               +--------+---------+
                                        |  
                                        v  (Physical Bus Handshake)
                               +--------+---------+
                               |   DUT Memory     |  (Hardware Core Under Test)
                               +--------+---------+
                                        |
                                        v  (Monitors Interface Signals)
                               +--------+---------+
                               |    mem_mon       |  (Samples Pin Transitions)
                               +----+--------+----+
                                    |        |
                  (mon2cov Mailbox) |        | (mon2sbd Mailbox)
                                    v        v
                   +------------------+    +------------------+
                   |     mem_cov      |    |     mem_sbd      |
                   | (Functional Cov) |    | (Scoreboard Chk) |
                   +------------------+    +------------------+

├── memory.v           # Parameterized Core Hardware RTL Design
├── mem_common.sv      # Defines Global Configuration Parameters, Mailboxes, and Stats
├── mem_tx.sv          # Transaction Object containing randomized constraint blocks
├── mem_if.sv          # Interface defining Clocking Blocks and Modports
├── mem_gen.sv         # Generator Class executing transaction randomization loops
├── mem_bfm.sv         # Bus Functional Model (Driver) mapping classes to pin logic
├── mem_mon.sv         # Monitor monitoring physical signal transactions
├── mem_cov.sv         # Functional Coverage class checking bin sample densities
├── mem_agent.sv       # Layered Component wrapping Gen, BFM, Monitor, and Coverage
├── mem_sbd.sv         # Scoreboard capturing mismatch metrics against reference memory
├── mem_env.sv         # Top Environment compiling structural tracking components
├── mem_tb.sv          # Top Verification module anchoring the clock generator & interface
└── README.md          # Project documentation front page

# Compile and parse top-level verification modules
vlog mem_tb.sv -l compilation.log

# Execute simulation engine and load coverage database metrics
vsim -c top -do "run -all; coverage save -onexit metrics.ucdb; quit"
