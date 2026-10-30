import socket
import json
import sys

ROUTER_PORT = 50000
BUFFER_SIZE = 65535

def main(router_name):
    local_address = f"{router_name}_endpoint"
    print(f"[{local_address}] Listening for messages")

    comms = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    comms.bind(("0.0.0.0", ROUTER_PORT))

    while True:
        data, addr = comms.recvfrom(BUFFER_SIZE)
        packet = json.loads(data.decode())
        print(f"[{local_address}] Received message: {packet['data']} from {packet['source']}")

if __name__ == "__main__":
    main(sys.argv[1])
