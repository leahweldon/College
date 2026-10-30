# Author: Leah Weldon
import socket
import os
from PIL import Image
import time

# Constants
BUFFER_SIZE = 1024
PUBLICATION = 0x02
CONTENT = 0x03
SUBSCRIBED = 0x04
UNSUBSCRIBED = 0x05
VIDEO = 0x06
TEXT = 0x07
AUDIO = 0x08
TIMESTAMP = 0x09  # New constant for timestamp
CHUNK_SIZE = 4096  # Size of each audio chunk

frame_no = 1

def get_video_frame_path(frame_no):
    return f"./FrameSamples/frame{str(frame_no).zfill(3)}.png"

def construct_header(pid, sn, pt, timestamp=0):
    ts_bytes = timestamp.to_bytes(4, 'big')  # 4 bytes for the timestamp
    return pid.encode() + bytes([sn, pt]) + ts_bytes

def send_audio_content(UDPClientSocket, producer_id, stream_number, server_address_port):
    audio_path = './AudioSample.m4v'
    
    if not os.path.exists(audio_path):
        print(f"Audio file not found: {audio_path}")
        return
    
    with open(audio_path, 'rb') as audio_file:
        audio_data = audio_file.read()
        
        # Split the audio data into smaller chunks
        start_index = 0
        end_index = CHUNK_SIZE

        while start_index < len(audio_data):
            chunk = audio_data[start_index:end_index]
            content_header = construct_header(producer_id, stream_number, AUDIO)
            UDPClientSocket.sendto(content_header + chunk, server_address_port)
            print("Sent audio chunk.")

            # Update indices for the next chunk
            start_index = end_index
            end_index += CHUNK_SIZE

def send_all_frames(UDPClientSocket, producer_id, stream_number, server_address_port):
    global frame_no
    while True:
        frame_path = get_video_frame_path(frame_no)
        if not os.path.exists(frame_path):
            print("No more frames to send.")
            break

        with Image.open(frame_path) as img:
            frame_data = img.tobytes()
            content_header = construct_header(producer_id, stream_number, VIDEO)
            UDPClientSocket.sendto(content_header + frame_data, server_address_port)
            print(f"Sent frame {frame_no}")
        frame_no += 1

def send_content(UDPClientSocket, producer_id, stream_number, server_address_port):
    content_type = input("Enter content type (video, text, audio, audio_video):").strip().lower()
    
    if content_type == "video":
        send_all_frames(UDPClientSocket, producer_id, stream_number, server_address_port)
    elif content_type == "text":
        file_path = "Text.txt"
        try:
            with open(file_path, 'r') as file:
                text = file.read()
            header = construct_header(producer_id, stream_number, TEXT)
            UDPClientSocket.sendto(header + text.encode(), server_address_port)
            print(f"Sent text from file: {file_path}")
        except FileNotFoundError:
            print(f"File {file_path} not found.")
    elif content_type == "audio":
        send_audio_content(UDPClientSocket, producer_id, stream_number, server_address_port)
    elif content_type == "audio_video":
        send_audio_content(UDPClientSocket, producer_id, stream_number, server_address_port)
        send_all_frames(UDPClientSocket, producer_id, stream_number, server_address_port)
    else:
        print("Invalid choice.")

def start_sending_content(pid, sn):
    UDPClientSocket = socket.socket(family=socket.AF_INET, type=socket.SOCK_DGRAM)
    UDPClientSocket.settimeout(10)

    header = construct_header(pid, sn, PUBLICATION)
    print(f"Sending initial publication for producer {pid} and stream {sn}")
    UDPClientSocket.sendto(header + b"Publication", serverAddressPort)

    try:
        ack = UDPClientSocket.recvfrom(BUFFER_SIZE)
        print(f"Received from Broker: {ack[0].decode()}")

        while True:
            send_content(UDPClientSocket, pid, sn, serverAddressPort)

            try:
                notification = UDPClientSocket.recvfrom(BUFFER_SIZE)
                pt = notification[0][7]

                if pt == SUBSCRIBED:
                    print(f"Consumer subscribed to producer {pid} stream {sn}")
                elif pt == UNSUBSCRIBED:
                    print(f"Consumer unsubscribed from producer {pid} stream {sn}")

            except socket.timeout:
                print("Waiting for the next action...")

    except socket.timeout:
        print("No acknowledgment received from broker. Trying again...")
        start_sending_content(pid, sn)

serverAddressPort = ("broker", 50000)

producer_id = input("Enter the producer ID (e.g., ABCD99): ")
stream_number = int(input("Enter the stream number (0-255): "))

start_sending_content(producer_id, stream_number)





















