# CPU Architecture

This project implements a 5-stage pipelined CPU:
- IF: Instruction Fetch
- ID: Instruction Decode
- EX: Execute
- MEM: Memory
- WB: Write Back

Hazard handling:
- Load-use hazard detection
- Data forwarding from EX/MEM and MEM/WB
