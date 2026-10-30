# Assignment 01 – UDP Multimedia Publish–Subscribe Protocol

**CSU33031 – Computer Networks · Trinity College Dublin · October 2023**

## Overview

This assignment investigates a UDP-based publish–subscribe protocol for distributing text, video-frame and audio data between three types of network participants: producers, a central broker and consumers. The archived implementation is written in Python using datagram sockets, with a Dockerfile from the original development environment.

The producer publishes content under a producer identifier and stream number. Consumers subscribe to an individual stream or to all streams from a producer. The broker maintains the subscription records and forwards received content to the corresponding consumers.

This directory preserves the **historical coursework implementation** and its submitted 19-page report. It has not been rewritten into a modern networking framework or represented as a production-ready streaming system.

## Architecture

```text
Producer(s) -- UDP publications and content --> Broker
                                                 |
Consumer(s) -- UDP subscriptions / cancellations -+
                                                 |
Consumer(s) <-- UDP forwarded content ------------+
```

The three main components are:

- **Producer (`producer.py`):** Registers a stream with the broker, constructs content headers, and sends text, audio chunks or successive video frames.
- **Broker (`broker.py`):** Receives UDP datagrams, tracks producers and stream subscriptions, acknowledges control messages and forwards content to subscribed consumers.
- **Consumer (`consumer.py`):** Sends subscription/unsubscription requests, processes incoming datagrams, displays text and accumulates audio chunks for local output.

The producer and broker use a UDP port of **50000**. The original programs expect the broker to be accessible through the hostname `broker`, as provided in the coursework's container-network setup.

## Protocol Design

The source implements compact application-level headers rather than relying on a built-in publish–subscribe protocol.

| Field | Size | Purpose |
|---|---:|---|
| Producer identifier | 6 bytes | Identifies the publisher; the implementation assumes a six-byte encoded identifier |
| Stream number | 1 byte | Selects a stream; `0xFF` denotes all streams for subscriptions |
| Packet type | 1 byte | Distinguishes control messages and multimedia content |
| Timestamp | 4 bytes | Included in content headers; the archived producer currently defaults this field to zero |
| Payload | Variable | Contains text, audio bytes or video-frame bytes where applicable |

Subscription and unsubscription messages use the initial **8-byte control header**. Publication and content packets are constructed with a **12-byte header** including the timestamp field.

The relevant packet-type constants include subscription (`0x01`), publication (`0x02`), video (`0x06`), text (`0x07`) and audio (`0x08`). Unsubscription is represented by `0x00`.

## Repository Contents

| File | Description |
|---|---|
| [`Source/producer.py`](Source/producer.py) | Producer implementation, content selection, header construction and multimedia transmission |
| [`Source/broker.py`](Source/broker.py) | Central UDP broker, subscription management and content forwarding |
| [`Source/consumer.py`](Source/consumer.py) | Subscription controls, message processing and audio-chunk accumulation |
| [`Source/Dockerfile`](Source/Dockerfile) | Preserved Dockerfile from the original coursework environment |
| [`Source/Text.txt`](Source/Text.txt) | Small text payload used by the producer's text-transmission path |
| [`Report/Assignment-01-Publish-Subscribe-Protocol-Report.pdf`](Report/Assignment-01-Publish-Subscribe-Protocol-Report.pdf) | Submitted report documenting background research, protocol design, implementation, packet captures, evaluation and reflection |

## Development and Testing Context

The original project uses Python's `socket` module. Image handling depends on **Pillow**; the consumer also imports **pydub**. The submitted report discusses the network topology, Docker environment, protocol headers and observed network traffic.

For historical context, the intended workflow was to start the broker, start one or more consumers, subscribe to a producer/stream and then start the corresponding producer. The producer provides interactive options for text, video, audio and combined audio/video transmission.

**This curated archive is not a turnkey runnable release.** In particular:

- The original Dockerfile refers to media directories which are not present in this public archive, and its package-installation steps have not been validated against a current container image.
- The source expects the hostname `broker` to resolve within an appropriate network or container configuration.
- The original multimedia samples and extracted video frames were omitted because their redistribution rights are not established.
- The current producer sends raw pixel bytes for video frames, while the consumer does not reconstruct those frames into a playable stream.
- The application does not implement comprehensive sequence reordering, loss recovery or an explicit congestion/flow-control protocol.

These are limitations of the retained historical implementation, **not claims that the assignment was retested or modernised** during archiving. The submitted report should be consulted for the original design rationale, experimental screenshots and evaluation.

## Provenance and Scope

The Python code, Dockerfile, text fixture and report have been retained from the original coursework archives. The source files have not been silently modified to make the assignment appear more complete or reliable than the recovered implementation.

Third-party media samples, extracted video frames, duplicate files, lecture-provided templates and unrelated packet captures are excluded from the public package. The original supplied ZIPs remain the source of record for those omitted local assets.

---

> This project is part of a personal academic archive. It documents a student implementation of a UDP publish–subscribe protocol developed for Computer Networks in 2023; it is not intended to be a production streaming service.
