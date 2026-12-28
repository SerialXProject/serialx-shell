#!/usr/bin/env python3
import argparse
from pySerialX.serialx_communication import SerialXCommunication
from pySerialX.version import __version__

__shell_version__ = "1.0.1"

def get_args():
    parser = argparse.ArgumentParser(description="Console Arduino")
    parser.add_argument("-port", type=str, help="Serial port (e.g., COM3 or /dev/ttyUSB0 or Net/Tcp)")
    parser.add_argument("-baud", type=int, help="Baud rate (default 9600) or NET/TCP IP (default 127.0.0.1)")
    parser.add_argument("-jit", type=bool, help="Use JIT compiler (default True)")
    parser.add_argument("-f", type=str, default=None, help="File to execute")
    return parser.parse_args()


print(f"SERIALX SHELL v{__shell_version__}")
print(f"PySerialX v{__version__}")

args = get_args()
port, baud, jit, file = args.port, args.baud, args.jit, args.f

if not port:
    port = input("Enter serial port (e.g., COM3 or /dev/ttyUSB0 or Net/Tcp): ").strip()

if port.lower() == "net/tcp" and (baud == 9600 or baud is None):
    user_input = input("Enter TCP host (e.g., 127.0.0.1): ").strip()
    baud = user_input if user_input else "127.0.0.1"
elif not baud:
    user_input = input("Enter baud rate (default 9600): ").strip()
    baud = int(user_input) if user_input else 9600

file_lines = None
script_name = None
script_version = None

if file:
    try:
        with open(file, "r", encoding="utf-8") as f:
            file_lines = f.readlines()
        print(f"File '{file}' loaded successfully.")

        for raw_line in file_lines:
            stripped = raw_line.strip()
            if script_version is None and stripped.startswith("@v"):
                script_version = stripped[2:].strip()
            elif script_name is None and stripped.startswith("@"):
                script_name = stripped[1:].strip()

        normalized_file = file.lower()
        if normalized_file.endswith(".serialx") and not normalized_file.endswith(".serialx_jit"):
            jit = True
        elif normalized_file.endswith(".serialx_jit"):
            jit = False
    except Exception as e:
        print(f"Error opening file '{file}': {e}")
        file = None
        file_lines = None

if not jit or type(jit) is not bool:
    user_input = input("Use JIT compiler? (default True): ").strip().lower()
    jit = user_input != "false" and user_input != "no" and user_input != "0"

arduino = None
try:
    send_message = "PC Client >>>"
    receive_message = "Arduino <<<"

    def _send_code(code):
        print(send_message + " " + code)
        arduino.send_line(code)

    def _show_code(code):
        print(receive_message + " " + code)

    arduino = SerialXCommunication(port=port, baud_rate=baud, jit=jit)

    if file and file_lines is not None:
        print(f"Avvio Esecuzione file ({file})...")
        print(f"Script Name: {script_name if script_name is not None else 'N/A'}")
        print(f"Version: {script_version if script_version is not None else 'N/A'}")

        for raw_line in file_lines:
            cmd = raw_line.strip()
            if not cmd:
                continue
            if cmd.startswith("#!") or cmd.startswith("@") or cmd.startswith("//"):
                continue

            try:
                _send_code(cmd)
            except RuntimeError as e:
                print(f"RuntimeError: {e}")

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
        if arduino is not None:
            arduino.close()
    except Exception:
        pass