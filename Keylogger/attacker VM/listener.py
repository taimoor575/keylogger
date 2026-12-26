#!/usr/bin/env python3
import socket

def start_listener():
    host = '0.0.0.0'  # Listen on all interfaces
    port = 5000
    
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        s.bind((host, port))
        s.listen()
        print(f"Listening on port {port}...")
        
        conn, addr = s.accept()
        with conn:
            print(f"Connection from {addr}")
            while True:
                data = conn.recv(1024)
                if not data:
                    break
                print(data.decode('utf-8'), end='', flush=True)
        #target sends encrypted data. data is decrypted on attacker end

if __name__ == "__main__":
    start_listener()
