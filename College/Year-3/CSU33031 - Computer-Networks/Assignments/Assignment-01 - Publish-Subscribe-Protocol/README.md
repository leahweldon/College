<sub>[← CSU33031 · Computer Networks](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 01 · UDP multimedia publish–subscribe protocol

**CSU33031 · Computer Networks · Trinity College Dublin · Year 3 · October 2023**
**Python · UDP sockets · Docker · Pillow · Wireshark**

A custom publish–subscribe protocol, built directly on UDP, for streaming text, video frames and audio between three kinds of participant: **producers**, a central **broker** and **consumers**. Producers publish content under a producer ID and stream number; consumers subscribe to a single stream or to every stream from a producer; the broker tracks subscriptions and forwards content to the right consumers.

The folder contains my Python implementation and the 19-page report I submitted.

## Architecture

```text
Producer(s) -- UDP publications and content --> Broker
                                                 |
Consumer(s) -- UDP subscriptions / cancellations -+
                                                 |
Consumer(s) <-- UDP forwarded content ------------+
```

- **Producer (`producer.py`):** registers a stream with the broker, builds content headers, and sends text, audio chunks or successive video frames.
- **Broker (`broker.py`):** receives datagrams, tracks producers and subscriptions, acknowledges control messages and forwards content to subscribers.
- **Consumer (`consumer.py`):** sends subscribe and unsubscribe requests, processes incoming datagrams, displays text and collects audio chunks for playback.

All three use UDP port **50000**, and expect the broker to be reachable at the hostname `broker`, as set up in the coursework's container network.

## Protocol design

Rather than using an existing publish–subscribe system, the protocol defines its own compact application-level headers:

| Field | Size | Purpose |
|---|---:|---|
| Producer ID | 6 bytes | Identifies the publisher |
| Stream number | 1 byte | Selects a stream; `0xFF` means all of a producer's streams |
| Packet type | 1 byte | Distinguishes control messages from text, audio and video content |
| Timestamp | 4 bytes | Part of the content header (currently always set to zero by the producer) |
| Payload | Variable | Text, audio bytes or video-frame bytes |

Subscribe and unsubscribe messages use the first **8 bytes** as a control header; publications and content packets use the full **12-byte** header. Packet types include unsubscribe (`0x00`), subscribe (`0x01`), publish (`0x02`), video (`0x06`), text (`0x07`) and audio (`0x08`).

## Files

| File | Description |
|---|---|
| [`Source/producer.py`](Source/producer.py) | Producer: content selection, header construction and multimedia transmission |
| [`Source/broker.py`](Source/broker.py) | Broker: subscription management and content forwarding |
| [`Source/consumer.py`](Source/consumer.py) | Consumer: subscription controls, message handling and audio-chunk collection |
| [`Source/Dockerfile`](Source/Dockerfile) | The container definition from the original development environment |
| [`Source/Text.txt`](Source/Text.txt) | A small text payload for the producer's text option |
| [`Report/Assignment-01-Publish-Subscribe-Protocol-Report.pdf`](Report/Assignment-01-Publish-Subscribe-Protocol-Report.pdf) | The submitted report: background research, protocol design, implementation, packet captures, evaluation and reflection |

## Running it

The programs use Python's `socket` module, **Pillow** for images and **pydub** in the consumer. Start the broker, then one or more consumers, subscribe to a stream, and start the matching producer, which offers text, video, audio or combined audio/video.

To run it today you would need to recreate the container network so that `broker` resolves, and supply your own media files: the original audio and video samples aren't included because their licences couldn't be confirmed.

## Design limitations

These are discussed in the report:

- Video frames are sent as raw pixel bytes, and the consumer doesn't reassemble them into a playable stream.
- There is no sequence reordering, loss recovery, or congestion and flow control.

## Provenance

The Python code, Dockerfile, text file and report are from my original submission. Third-party media samples, extracted video frames, lecture templates and unrelated packet captures are not included.

---

<sub>[← Back to Computer Networks](../../README.md) · [Year 3](../../../README.md)</sub>
