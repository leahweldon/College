# Author: Leah Weldon
import os
os.system('pip3 install pydub')
import socket
from pydub import AudioSegment
from PIL import Image
import io

# Constants
PUBLICATION = 0x02
CONTENT = 0x03
VIDEO = 0x06
TEXT = 0x07
AUDIO = 0x08
TIMESTAMP = 0x09  # New constant for timestamp
SUBSCRIPTION = 0x01
UNSUBSCRIPTION = 0x00
WINDOW_SIZE = 5
BUFFER_SIZE = 65536

def save_image_from_bytes(img_data, filename):
    with Image.open(io.BytesIO(img_data)) as image:
        image.save(filename)
    print(f"Image saved as {filename}")

def handle_audio(data, audio_chunk_list):
    print("Received Audio Chunk")
    audio_chunk_list.append(data)

def save_audio_to_file(audio_chunk_list, filename="received_audio.m4v"):
    with open(filename, "wb") as audio_file:
        for chunk in audio_chunk_list:
            audio_file.write(chunk)
    print(f"Audio saved as {filename}")

def user_input():
    while True:
        try:
            choice = int(input("Choose an action:\n1. Subscribe\n2. Unsubscribe\n3. Exit\n"))
            
            if choice == 3:
                exit()

            if choice not in [1, 2]:
                raise ValueError("Invalid choice.")
            
            pid = input("Enter Producer ID (e.g., 'ABCD99'): ").strip()
            sn = int(input("Enter Stream Number (0xFF for all streams): "), 16)
            return choice, pid, sn
        except ValueError as e:
            print(e)
            continue

def send_subscription_message(action, header):
    if action == 1:
        print("Consumer Status: Subscribed")
        UDPClientSocket.sendto(header, serverAddressPort)
        listen_for_messages()
    elif action == 2:
        print("Consumer Status: Unsubscribed")
        UDPClientSocket.sendto(header, serverAddressPort)
        listen_for_messages()

def listen_for_messages():
    audio_chunk_list = []  # for accumulating audio chunks

    try:
        while True:
            msgFromBroker, _ = UDPClientSocket.recvfrom(BUFFER_SIZE)
            
            pid = msgFromBroker[:6].decode()
            sn = msgFromBroker[6]
            pt = msgFromBroker[7]
            timestamp = msgFromBroker[8:12]  # Extract timestamp
            content = msgFromBroker[12:]
            
            if pt == TEXT:
                print(f"Received text content from {pid} for stream {sn}: {content.decode()}")
            elif pt == VIDEO:
                print(f"Received video frame from {pid} for stream {sn}: {repr(content)}")
            elif pt == AUDIO:
                handle_audio(content, audio_chunk_list)
                if len(audio_chunk_list) > 100:  # For example, save every 100 chunks
                    save_audio_to_file(audio_chunk_list)
                    audio_chunk_list = []

    except KeyboardInterrupt:
        # Save any remaining audio chunks when stopping listening
        if audio_chunk_list:
            save_audio_to_file(audio_chunk_list)
        print("\nExiting message listening mode. Choose another action or exit.")

serverAddressPort = ("broker", 50000)

UDPClientSocket = socket.socket(family=socket.AF_INET, type=socket.SOCK_DGRAM)

try:
    while True:
        action, ProducerID, StreamNumber = user_input()
        header = ProducerID.encode() + bytes([StreamNumber, SUBSCRIPTION if action == 1 else UNSUBSCRIPTION])
        send_subscription_message(action, header)

except KeyboardInterrupt:
    print("\nConsumer shutting down.")
finally:
    UDPClientSocket.close()





















