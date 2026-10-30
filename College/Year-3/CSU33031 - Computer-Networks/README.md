
# CSU33031 – Computer Networks

Coursework completed for **CSU33031 – Computer Networks** during Year 3 of Computer Science at **Trinity College Dublin**.

## Overview

This module explored the principles of computer networking, including network protocols, communication between distributed processes, packet transmission, routing, addressing and network performance.

The practical coursework focused on designing and implementing networking protocols using Python socket programming and UDP datagrams. Two substantial assignments investigated different aspects of network communication: the distribution of multimedia content through a publish–subscribe architecture and the forwarding of packets across interconnected networks.

The first assignment developed a custom UDP-based publish–subscribe protocol, incorporating producers, a central broker and consumers. The project explored subscription management, packet-header design, stream identification and the transmission of text, audio and video-frame data.

The second assignment investigated flow forwarding across a simulated multi-network topology. Using Docker Compose and Python, the coursework explored communication between routers and endpoints, broadcast-based route discovery, application-layer addressing and the inspection of network traffic.

The repository preserves both original coursework implementations, their submitted technical reports and available supporting evidence. Each assignment is organised separately, with documentation covering its architecture, implementation and historical development context.

## Topics Covered

- Computer network architecture and protocol design
- Network communication and distributed processes
- The Internet protocol suite and transport-layer communication
- UDP datagrams and connectionless communication
- Socket programming using Python
- Application-layer protocol development
- Packet structure, binary headers and message encoding
- Publish–subscribe communication architectures
- Producer, broker and consumer interaction
- Stream identification and subscription management
- Multimedia data transmission over networks
- Packet ordering, timestamping and transmission limitations
- Network topology design and segmentation
- IP addressing and network interfaces
- Routing and packet-forwarding concepts
- Broadcast communication and route discovery
- Duplicate-packet detection and suppression
- Network simulation using Docker containers
- Network traffic capture and packet inspection
- Flow control, reliability and fault-tolerance considerations
- Network performance analysis and technical evaluation

## Technology

- **Programming Language:** Python
- **Networking:** Python `socket` module and UDP datagrams
- **Containerisation:** Docker and Docker Compose
- **Multimedia Libraries:** Pillow and pydub
- **Network Analysis:** Wireshark, tcpdump and PCAP captures
- **Supporting Tools:** Make and Linux command-line utilities
- **Documentation:** Technical reports, network diagrams, screenshots and packet captures
- **Techniques:** Socket programming, custom protocol design, distributed communication, subscription management, network segmentation, broadcast-based discovery and packet analysis

## Repository Contents

### Programming Assignments

| Assignment | Source and documentation | Focus |
|---|---|---|
| **01 – UDP Multimedia Publish–Subscribe Protocol** | [`Assignment-01 - Publish-Subscribe-Protocol/`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/) | Custom UDP protocol supporting producer–broker–consumer communication, multimedia packet handling and stream subscriptions |
| **02 – Flow Forwarding** | [`Assignment-02 - Flow-Forwarding/`](Assignments/Assignment-02%20-%20Flow-Forwarding/) | Simulated multi-network topology exploring router communication, packet forwarding, broadcast-based discovery and traffic analysis |

### Assignment 01 - UDP Multimedia Publish–Subscribe Protocol

The first assignment involved designing a custom publish–subscribe protocol to distribute multimedia content between network participants using UDP.

The system was organised around three components:

1. **Producer:** Publishes content under a producer identifier and stream number, constructing protocol headers and transmitting text, audio chunks or video-frame data.
2. **Broker:** Receives publications and subscription requests, maintains producer and consumer records, and forwards content to interested consumers.
3. **Consumer:** Subscribes or unsubscribes from individual streams or all streams associated with a producer, receiving the content forwarded by the broker.

#### Protocol Architecture

The implementation uses a central broker to decouple content producers from consumers.

```text
                  UDP Publications
    Producer  ------------------------>
                                           Broker
    Producer  ------------------------>       |
                                             |
                                        Subscriptions
                                             |
                                             v
                                          Consumer
                                             ^
                                             |
                                      Forwarded Content
```

The protocol uses a compact binary header to identify producers, distinguish streams and classify messages.

Its principal fields include:

| Field | Purpose |
|---|---|
| Producer Identifier | Identifies the publishing source |
| Stream Number | Distinguishes streams belonging to a producer |
| Packet Type | Identifies subscriptions, publications and content types |
| Timestamp | Provides a timestamp field in content packet headers |
| Payload | Carries text, audio or video-frame data |

The implementation distinguishes between control messages and multimedia content, using an eight-byte base header and an additional timestamp field for applicable packets.

#### Implementation

The coursework explores:

- Creating UDP sockets for communication between independent processes.
- Designing and encoding custom application-level packet headers.
- Registering producers and associating content with individual streams.
- Managing consumer subscriptions and unsubscriptions.
- Supporting subscriptions to individual streams or all streams from a producer.
- Forwarding received content to the appropriate subscribers.
- Handling text messages, audio chunks and video-frame data.
- Investigating the limitations of UDP for multimedia transmission.
- Evaluating the protocol through recorded network observations.

The accompanying report documents the theoretical background, topology, protocol design, implementation, experimental observations and reflection on the completed work.

#### Assignment Files

| Resource | Files | Description |
|---|---|---|
| Producer | [`producer.py`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/Source/producer.py) | UDP producer with content selection, stream identifiers, packet-header construction and multimedia transmission |
| Broker | [`broker.py`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/Source/broker.py) | Central UDP broker responsible for receiving messages, managing subscriptions and forwarding content |
| Consumer | [`consumer.py`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/Source/consumer.py) | Consumer-side subscription controls, message reception and audio-chunk handling |
| Docker Configuration | [`Dockerfile`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/Source/Dockerfile) | Preserved container configuration from the original development environment |
| Text Fixture | [`Text.txt`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/Source/Text.txt) | Example text payload used by the producer |
| Technical Report | [`Assignment-01-Publish-Subscribe-Protocol-Report.pdf`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/Report/Assignment-01-Publish-Subscribe-Protocol-Report.pdf) | Original 19-page report describing protocol design, implementation, captured traffic, evaluation and reflection |
| Project Documentation | [`README.md`](Assignments/Assignment-01%20-%20Publish-Subscribe-Protocol/README.md) | Detailed architecture, protocol specification, file descriptions and implementation limitations |

### Assignment 02 –-Flow Forwarding

The second assignment investigated packet forwarding and routing behaviour across interconnected networks.

The project used Docker Compose to model a network of routers and endpoints, with communication implemented using Python UDP sockets.

The preserved configuration defines five routers, four endpoints and seven Docker networks, divided into four stub networks and three transit networks.

The coursework examined how network messages could be propagated between routers and how network topology, addressing and packet-handling decisions influence communication.

#### Network Architecture

The simulated network contains:

- **Routers:** Processes responsible for receiving messages and propagating packets between network participants.
- **Endpoints:** Processes that generate messages or listen for incoming data.
- **Stub Networks:** Network segments containing endpoints and their associated routers.
- **Transit Networks:** Shared network segments connecting routers.
- **UDP Packets:** Application-layer messages containing source, destination and payload information.

Docker Compose provides isolated network environments for the router and endpoint processes, allowing communication to be examined across multiple interconnected subnets.

#### Implementation and Analysis

The coursework explores:

- Constructing multi-network topologies with Docker Compose.
- Configuring router and endpoint processes across distinct subnets.
- Sending and receiving UDP datagrams.
- Encoding network messages using JSON.
- Identifying source and destination endpoints.
- Broadcasting packets between routers.
- Suppressing repeated processing of previously broadcast packets.
- Investigating route discovery and packet-forwarding approaches.
- Capturing traffic from selected router interfaces.
- Analysing network activity through packet captures.
- Evaluating scalability, reliability and potential routing improvements.

#### Testing and Supporting Evidence

The original coursework archive contains network diagrams, Docker screenshots and packet captures collected during development.

The retained PCAP files provide examples of network traffic from the simulated environment. Supporting screenshots document the configured containers, networks and recorded program output.

The submitted report discusses the project's design, implementation, experimental observations, challenges and potential improvements.

#### Assignment Files

| Resource | Files | Description |
|---|---|---|
| Router Implementation | [`Router.py`](Assignments/Assignment-02%20-%20Flow-Forwarding/Source/Router.py) | UDP router handling incoming messages, broadcast propagation and duplicate-packet suppression |
| Endpoint Sender | [`Endpoint.py`](Assignments/Assignment-02%20-%20Flow-Forwarding/Source/Endpoint.py) | Endpoint program constructing and transmitting application-layer messages |
| Endpoint Listener | [`EndpointListen.py`](Assignments/Assignment-02%20-%20Flow-Forwarding/Source/EndpointListen.py) | UDP listener for incoming endpoint messages |
| Network Configuration | [`compose.yaml`](Assignments/Assignment-02%20-%20Flow-Forwarding/Source/compose.yaml) | Docker Compose definition of routers, endpoints and interconnected networks |
| Build and Support Files | [`Source/`](Assignments/Assignment-02%20-%20Flow-Forwarding/Source/) | Dockerfile, Makefile, constants and supporting configuration |
| Technical Report | [`Assignment-02-Flow-Forwarding-Report.pdf`](Assignments/Assignment-02%20-%20Flow-Forwarding/Report/Assignment-02-Flow-Forwarding-Report.pdf) | Original 27-page report documenting network design, implementation, analysis and evaluation |
| Network Diagram | [`Topology-Sketch.png`](Assignments/Assignment-02%20-%20Flow-Forwarding/Evidence/Diagrams/Topology-Sketch.png) | Retained network-topology diagram |
| Packet Captures | [`Evidence/Packet-Captures/`](Assignments/Assignment-02%20-%20Flow-Forwarding/Evidence/Packet-Captures/) | Original router traffic captures for network inspection |
| Screenshots | [`Evidence/Screenshots/`](Assignments/Assignment-02%20-%20Flow-Forwarding/Evidence/Screenshots/) | Docker configuration and runtime evidence |
| Project Documentation | [`README.md`](Assignments/Assignment-02%20-%20Flow-Forwarding/README.md) | Assignment overview, source provenance and implementation context |

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU33031 – Computer Networks  
**Academic Year:** 2023–2024  
**Year:** 3  
**Semester:** 1

## Archive Note

Both assignments are preserved as historical coursework from the 2023–2024 academic year.

The repository contains the original student implementations and submitted reports, with supporting material selected from the available coursework archives. Duplicate development files, lecturer-provided material and unrelated files have been excluded.

---

> This repository is maintained as a personal academic archive. The coursework reflects the networking concepts studied, protocols implemented and technical analyses undertaken during the module.
