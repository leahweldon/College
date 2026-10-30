# Author: Leah Weldon
import socket
from collections import defaultdict

# Constants
BUFFER_SIZE = 65536  # Increase buffer size for larger video and audio frames
PUBLICATION = 0x02
CONTENT = 0x03
VIDEO = 0x06
TEXT = 0x07
AUDIO = 0x08  
TIMESTAMP = 0x09  # New constant for timestamp
SUBSCRIPTION = 0x01
UNSUBSCRIPTION = 0x00

# Configuration
localIP = "0.0.0.0"
localPort = 50000

# Maintain records of subscriptions.
subscriptions = defaultdict(set)
producer_addresses = defaultdict(set)

UDPServerSocket = socket.socket(family=socket.AF_INET, type=socket.SOCK_DGRAM)
UDPServerSocket.bind((localIP, localPort))

print("Broker up and listening")

def forward_frames_to_consumers(pid, sn, frame_data, pt, timestamp):
    key_stream = (pid, sn)
    key_producer = pid

    # Union of consumers subscribed to specific stream and those subscribed to all streams of the producer
    consumer_addresses = subscriptions.get(key_stream, set()).union(subscriptions.get(key_producer, set()))

    for ca in consumer_addresses:
        try:
            print(f"Forwarding content to consumer at address {ca}")
            UDPServerSocket.sendto(pid.encode() + bytes([sn, pt]) + timestamp + frame_data, ca)
        except socket.error as se:
            print(f"Socket error when sending to consumer at {ca}. Error: {se}")
            # Optionally remove the consumer if there's a consistent socket error
            subscriptions[key_stream].discard(ca)
            subscriptions[key_producer].discard(ca)
        except Exception as e:
            print(f"Failed to send message to consumer at {ca}. Removing from subscription list. Error: {e}")
            subscriptions[key_stream].discard(ca)
            subscriptions[key_producer].discard(ca)

try:
    while True:
        message, address = UDPServerSocket.recvfrom(BUFFER_SIZE)

        pid = message[:6].decode()
        sn = message[6]
        pt = message[7]
        timestamp = message[8:12]
        content = message[12:]

        if pt == PUBLICATION:
            print(f"Publication from producer {pid} for stream {sn}")
            producer_addresses[pid].add(address)  # Track producer's address
            UDPServerSocket.sendto(b"Publication Received", address)

        # Forward content frames (whether they're VIDEO, TEXT, CONTENT, or AUDIO)
        elif pt in [VIDEO, TEXT, CONTENT, AUDIO]:
            print(f"Received content from producer {pid} for stream {sn}")
            forward_frames_to_consumers(pid, sn, content, pt, timestamp)

        elif pt == SUBSCRIPTION:
            print(f"Subscription from consumer for producer {pid} and stream {sn}")
            key = (pid, sn) if sn != 0xFF else pid
            subscriptions[key].add(address)
            UDPServerSocket.sendto(b"Subscription Successful", address)

        elif pt == UNSUBSCRIPTION:
            print(f"Unsubscription from consumer for producer {pid} and stream {sn}")
            key = (pid, sn) if sn != 0xFF else pid
            subscriptions[key].discard(address)  # Using discard so no error if address doesn't exist
            if not subscriptions[key]:
                del subscriptions[key]
            UDPServerSocket.sendto(b"Unsubscription Successful", address)

except KeyboardInterrupt:
    print("\nBroker shutting down.")
except Exception as e:
    print(f"Error: {e}")
finally:
    UDPServerSocket.close()












