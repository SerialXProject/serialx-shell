#!/usr/bin/env python3
import argparse
from pySerialX.serialx_communication import SerialXCommunication
from pySerialX.version import __version__

def get_args():
    parser = argparse.ArgumentParser(description="Console Arduino")
    parser.add_argument("-port", type=str, help="Serial port (e.g., COM3 or /dev/ttyUSB0 or Net/Tcp)")
    parser.add_argument("-baud", type=int, help="Baud rate (default 9600) or NET/TCP IP (default 127.0.0.1)")
    parser.add_argument("-jit", type=bool, help="Use JIT compiler (default True)")
    parser.add_argument("-f", type=str, default=None, help="File to execute")
    return parser.parse_args()

print("SERIALX SHELL")
print(f"PySerialX v{__version__}")

args = get_args()
port, baud, jit, file = args.port, args.baud, args.jit, args.f
if not port:
    port = input("Enter serial port (e.g., COM3 or /dev/ttyUSB0 or Net/Tcp): ").strip()
if port.lower() == "net/tcp" and (baud == 9600 or baud == None):
    user_input = input("Enter TCP host (e.g., 127.0.0.1): ").strip()
    baud = user_input if user_input else "127.0.0.1"
elif not baud:
    user_input = input("Enter baud rate (default 9600): ").strip()
    baud = int(user_input) if user_input else 9600
if file:
    try:
        with open(file, 'r') as f:
            print(f"File '{file}' loaded successfully.")

        normalized_file = file.lower()
        if normalized_file.endswith('.serialx') and not normalized_file.endswith('.serialx_jit'):
            jit = True
        elif normalized_file.endswith('.serialx_jit'):
            jit = False
    except Exception as e:
        print(f"Error opening file '{file}': {e}")
        file = None
if not jit or type(jit) is not bool:
    user_input = input("Use JIT compiler? (default True): ").strip().lower()
    jit = user_input != "false" and user_input != "no" and user_input != "0"

try:
    send_message = "PC Client >>>"
    receive_message = "Arduino <<<"

    def _send_code(code):
        print(send_message + " " + code)
        arduino.send_line(code)

    def _show_code(code):
        print(receive_message + " " + code)

    arduino = SerialXCommunication(port=port, baud_rate=baud, jit=jit)

    print("Write commands (type 'exit' to quit):")

    while True:
        cmd = input(send_message + " ")
        if cmd.lower() == "exit":
            print("Exiting...")
            break

        try:
            arduino.send_line(cmd)
        except RuntimeError as e:
            print(f"RuntimeError: {e}")

except KeyboardInterrupt:
    print("\nClosing console...")

finally:
    try:
        arduino.close()
    except:
        pass