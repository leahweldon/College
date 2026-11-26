<sub>[← CSU33031 · Computer Networks](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 02 · Flow forwarding

**CSU33031 · Computer Networks · Trinity College Dublin · Year 3 · 2023–24**
**Python · UDP sockets · Docker Compose · Wireshark**

This assignment builds **reactive forwarding** across a multi-network topology. Python programs act as routers and endpoints, exchanging UDP datagrams across Docker networks that model separate subnets. When an endpoint sends to an unknown destination, routers broadcast a route request, suppress duplicates, and learn the path for later packets.

The 27-page report covers the problem, the forwarding design, the Docker topology, design decisions, captured traffic, limitations and reflection.

## What's in this folder

| Folder | Contents |
|---|---|
| [`Source/`](Source/) | The router and endpoint programs (`Router.py`, `Endpoint.py`, `EndpointListen.py`), the Docker Compose topology and support files |
| [`Report/`](Report/) | The 27-page coursework report |
| [`Evidence/Diagrams/`](Evidence/Diagrams/) | The network-topology sketch |
| [`Evidence/Screenshots/`](Evidence/Screenshots/) | Docker network and runtime screenshots from development |
| [`Evidence/Packet-Captures/`](Evidence/Packet-Captures/) | Packet captures from three routers, recorded in the original environment |

The source files are those from the final solution folder and match the filenames described in the report. They are unchanged from the original.

## Concepts

- UDP datagram exchange between endpoint and router processes
- Docker networks modelling interconnected subnets
- Broadcast route requests with duplicate-packet suppression
- Application-layer message fields for source, destination and payload
- Inspecting captured traffic with packet-analysis tools
- Trade-offs around broadcast overhead, route discovery, network changes and fault tolerance

## Academic context

**University:** Trinity College Dublin
**Course:** Computer Science
**Module:** CSU33031 · Computer Networks
**Assignment:** 2 · Flow forwarding
**Academic year:** 2023–24
**Year:** 3

---

<sub>[← Back to Computer Networks](../../README.md) · [Year 3](../../../README.md)</sub>
