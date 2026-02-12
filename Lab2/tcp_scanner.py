import socket
import sys

def tcp_scanner(target, port):
   """
   We are creating an instance of the socket class where socket.AF_INET means IPv4, 
   and socket.SOCK_STREAM means TCP
   """
   try:
         tcp_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
         tcp_sock.settimeout(1)  # Timeout error if packet is not sent/does not arrive in 1 s
         tcp_sock.connect((target, port))
         tcp_sock.close()
         return True
   except:
         """
         An exception is raised if there is a timeout or no connection was established with
         the target.
         """
         return False

def main():
   """
   sys.argv needs to be an array of length 2 where sys.argv[0] = tcp_scanner.py,
   and sys.argv[1] = target IP address
   """
   if len(sys.argv) != 2:
         print("Usage: python tcp_scanner.py <Metasploitable-2_IP>")
         sys.exit(1)

   target = sys.argv[1]
   print(f"Scanning TCP ports on {target}...")
   """
   We scan ports 1-1024 because these are the well known and priviledged ports
   used by major services
   """
   for port in range(1, 1024):
         if tcp_scanner(target, port):
            print(f"[*] Port {port}/tcp is open")

if __name__ == "__main__":
   main()