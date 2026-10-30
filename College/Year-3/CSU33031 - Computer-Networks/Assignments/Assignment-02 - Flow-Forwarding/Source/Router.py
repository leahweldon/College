import socket
import json
import sys

ROUTER_PORT = 50000
BUFFER_SIZE = 65535

# List of other routers to broadcast
other_routers = ['router1', 'router2', 'router3', 'router4', 'router5']

# Keep track of packets that have already been broadcasted
broadcasted_packets = set()

def handle_request(packet, comms, source_router):
    packet_key = json.dumps(packet, sort_keys=True)
    
    # Check if the packet has already been broadcasted
    if packet_key in broadcasted_packets:
        return
    else:
        broadcasted_packets.add(packet_key)

    source = packet['source']
    dest = packet['destination']
    dest_router = dest.split('_')[0]

    # Check if destination is known (i.e., destination is this router)
    if dest_router == source_router:
        print(f"[{source_router}] Destination {dest} reached.")
    else:
        # Broadcast to other routers
        print(f"[{source_router}] Broadcasting to find {dest}")
        for router in other_routers:
            if router != source_router:
                try:
                    comms.sendto(json.dumps(packet).encode(), (router, ROUTER_PORT))
                    print(f"[{source_router}] Sent packet to {router}")
                except socket.gaierror as e:
                    print(f"Error sending to {router}: {e}")

def main():
    source_router = sys.argv[1]

    comms = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    comms.bind(("0.0.0.0", ROUTER_PORT))

    print(f"[{source_router}] Router up and listening")

    while True:
        message, addr = comms.recvfrom(BUFFER_SIZE)
        packet = json.loads(message.decode())
        print(f"[{source_router}] Received packet: {packet}")

        handle_request(packet, comms, source_router)

if __name__ == "__main__":
    main()
