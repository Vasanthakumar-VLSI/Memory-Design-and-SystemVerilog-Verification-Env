# Parameterized Memory Core: Design and SystemVerilog Verification Environment

This repository features a structural, class-based verification environment built from scratch in SystemVerilog. The layered architecture wraps a parameterized single-port memory core and implements Constrained-Random Verification (CRV), inter-process communication using mailboxes, a Scoreboard reference model for testing data integrity, and a Functional Coverage tracker to evaluate test completeness using generated UCDB databases.

---

## 🛠️ Verification Architecture Layering

The verification environment isolates testbench components using an Object-Oriented Programming (OOP) design. Components run concurrently, communicating dynamically through transactional mailboxes:

* **`mem_common.sv`:** Contains global parameters (`WIDTH`, `DEPTH`), dynamic simulation controls, and shared static `mailbox` channels (`gen2bfm`, `mon2cov`, `mon2sbd`).
* **`mem_tx.sv`:** The transaction object declaring randomized properties (`rand bit [WIDTH-1:0] wdata`, `rand bit [ADDR_WIDTH-1:0] addr`, `rand bit wt_rd`) bounded by constraints.
* **`mem_gen.sv`:** Generates random data transactions loop-by-loop and drives them into the inter-process channels.
* **`mem_bfm.sv`:** The Bus Functional Model (Driver). Fetches transactions from the mailbox, syncs with the virtual interface clocking block, and asserts physical pins.
* **`mem_mon.sv`:** Captures pin transitions passively from the bus interface and broadcasts the captured traffic to the evaluation units.
* **`mem_sbd.sv`:** The Scoreboard tracking mechanism. It maps data transactions to an internal reference matrix to instantly trace read/write mismatches.
* **`mem_cov.sv`:** Houses embedded SystemVerilog `covergroup` metrics monitoring address space selection and command cross-coverage.

---

## 🔌 Signal Port Actions & Handshake Behavior

The memory core design (`memory.v`) interacts with the SystemVerilog class-based testbench components via a physical system interface (`mem_if.sv`). The table below details the direction, bus width, and functional behavior of every signal port on the DUT:

| Port Name | Direction | Data Width | Action / Functional Behavior |
| :--- | :--- | :--- | :--- |
| **`clk`** | Input | 1-bit | **Master Clock:** Synchronizes all memory array updates. Write data captures and read output updates occur strictly on the positive edge of this clock (`posedge clk`). |
| **`rst`** | Input | 1-bit | **Synchronous Active-High Reset:** When asserted (`1`) on a rising clock edge, it overrides current requests, zeroes out the read output bus (`rdata`), and flushes all internal memory array slots back to `0`. |
| **`wt_rd`** | Input | 1-bit | **Write/Read Command Select:** Determines the current operation. Asserting `1` commands a **Write** operation to the memory array; driving `0` executes a **Read** loop. |
| **`addr`** | Input | `[ADDR_WIDTH-1:0]` | **Memory Address Bus:** Passes the target operational memory slot location. The width is dynamically evaluated using `$clog2(DEPTH)`. |
| **`wdata`** | Input | `[WIDTH-1:0]` | **Write Data Bus:** Carries the random data word produced by the testbench to be written into the specified memory address (only sampled when `wt_rd == 1` and handshaking is active). |
| **`valid`** | Input | 1-bit | **Testbench Validation Flag:** Driven high (`1`) by the BFM (Driver) to signal to the DUT that the address, command, and write data buses hold stable data ready to be processed. |
| **`ready`** | Output | 1-bit | **DUT Ready Handshake Flag:** Asserted by the memory core to indicate it is prepared to accept an operation. The Driver monitors this signal (`wait(vif.bfm_cb.ready == 1)`) before completing an active bus cycle. |
| **`rdata`** | Output | `[WIDTH-1:0]` | **Read Data Bus:** Exposes the data retrieved from the target address during read operations (`wt_rd == 0`). This bus is sampled by the Monitor to run verification checks. |

### 🤝 Interface Handshake Sequence
To prevent data corruption, the Bus Functional Model and the memory DUT follow this strict cycle sequence:
1. **Setup:** The BFM waits for a clock edge, sets up the `addr`, `wt_rd`, and `wdata` buses, and pulls `valid` high.
2. **Wait:** The BFM blocks further thread execution until the DUT returns a `ready == 1` state.
3. **Capture:** When both `valid` and `ready` are verified high on a positive clock edge, the memory records or updates data lanes.
4. **Teardown:** The BFM de-asserts `valid` and returns data lines to low (`0`), freeing the interface for the next transaction object.

---

## 🚀 Repository Directory Structure

```text
├── memory.v             # Configurable Core Memory RTL Design
├── list.svh             # File Include Manifest anchoring compilation order
├── mem_common.sv        # Shared Mailboxes, Global Parameters, and Stat Variables
├── mem_tx.sv            # Randomized Transaction Class with Constraint Blocks
├── mem_if.sv            # SystemVerilog Interface with Clocking Blocks & Modports
├── mem_gen.sv           # Stimulus Generator running loops for random transactions
├── mem_bfm.sv           # Bus Functional Model Driver implementing pin handshakes
├── mem_mon.sv           # Monitor capturing bus transitions on clock cycles
├── mem_cov.sv           # Functional Coverage Class defining covergroups & bins
├── mem_sbd.sv           # Scoreboard evaluating DUT data vs an internal golden model
├── mem_agent.sv         # Structural block wrapping Gen, BFM, Monitor, and Coverage
├── mem_env.sv           # Core Environment compiling Agent and Scoreboard elements
├── mem_tb.sv            # Top verification module mapping clock generation
├── run.do               # Simulation and compilation automation file
└── verification_ucdb/   # Saved functional coverage regression logs
    ├── 1WT.ucdb         # Coverage Database: Single Write transaction test log
    ├── 1WT_1RD.ucdb     # Coverage Database: Single Write followed by Single Read log
    ├── 5WT.ucdb         # Coverage Database: 5 Write transactions burst test log
    ├── 5WT_5RD.ucdb     # Coverage Database: 5 Write / 5 Read matching cycle log
    └── final.ucdb       # Merged Coverage Database showing cumulative regression closure
