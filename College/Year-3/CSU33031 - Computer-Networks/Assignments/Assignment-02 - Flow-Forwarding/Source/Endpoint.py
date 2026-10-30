import socket
import json
import sys
import time

ROUTER_PORT = 50000
BUFFER_SIZE = 65535

def main(router_name, destination_address):
    local_address = f"{router_name}_endpoint"
    print(f"[{local_address}] Endpoint started")

    comms = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    router_addr = (router_name, ROUTER_PORT)

    message_packet = {
        'type': 'message',
        'source': local_address,
        'destination': destination_address,
        'data': f"Message from {local_address} to {destination_address}"
    }

    print(f"[{local_address}] Sending message to {destination_address}")
    comms.sendto(json.dumps(message_packet).encode(), router_addr)

    # Simulate receiving a response
    time.sleep(2)
    print(f"[{local_address}] Received response: 'Message received at {destination_address}'")

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
