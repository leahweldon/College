# CSU33031 – Computer Networks: Assignment 2 — Flow Forwarding

Coursework archive for **CSU33031 – Computer Networks** at **Trinity College Dublin**, 2023–2024 (Year 3).

## Overview

This assignment investigated **reactive forwarding** in a multi-network topology, using Python UDP sockets and Docker Compose to model routers and endpoints. The accompanying 27-page report presents the problem, proposed packet-forwarding approach, Docker topology, design decisions, captured traffic, limitations and reflection.

The source files here come from the archived folder named `Assignment 2 - Solution` and most closely correspond to the filenames described in the report (`Router.py`, `Endpoint.py`, `EndpointListen.py`). They are preserved without changing their original algorithm or behaviour. Other experiments are retained separately in the private source archive, rather than merged into this snapshot.

## Repository Contents

| Directory | Contents |
|---|---|
| [`Source/`](Source/) | Archived Python programs, Docker Compose topology and support files |
| [`Report/`](Report/) | Original 27-page coursework report |
| [`Evidence/Diagrams/`](Evidence/Diagrams/) | Retained topology sketch from the coursework archive |
| [`Evidence/Screenshots/`](Evidence/Screenshots/) | Docker network and runtime screenshots from development |
| [`Evidence/Packet-Captures/`](Evidence/Packet-Captures/) | Three nonempty router PCAPs containing network traffic from the original environment |

## Architecture and Concepts

- UDP datagram exchange between endpoint and router processes
- Docker networks modelling interconnected subnets
- Broadcast-based route request propagation and duplicate-packet suppression
- Application-layer message fields for source, destination and payload
- Inspection of captured traffic using packet-analysis tools
- Consideration of broadcast overhead, discovery, network changes and fault tolerance

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU33031 – Computer Networks  
**Assignment:** 2 – Flow Forwarding  
**Academic Year:** 2023–2024  
**Year:** 3

---

> This archive preserves the original coursework submission materials and supporting evidence for educational and historical reference.
