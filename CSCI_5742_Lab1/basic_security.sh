#!/bin/bash
 # Variables
 SUBNET="192.168.10.0/24"    # Replace 'x' with the local subnet network address for your environment
 TARGET="192.168.10.103"       # Replace with the target IP or host IP (MS-2 Target VM)

echo "Enhanced Security Script"
echo "========================="

# Part 1: Collect Information About the Local Machine
 echo "Part 1: Information About My Own Machine"
 echo "========================================="
 echo "[*] System Information:"
 uname -a   # Displays system and kernel information
 echo

 echo "[*] Network Interfaces and IP Addresses:"
 ip addr show   # Displays network interfaces and IP addresses
 echo
 
 echo "[*] ARP Table:"
 arp -a   # Display the ARP table. Map of IP addresses to MAC addresses
 echo
 
 echo "[*] Open Ports on Local Machine:"
 sudo netstat -tuln   # sudo allows us to execute commands at elevated privilges while netstat -tuln shows open TCP/UDP ports
 echo
 
 # Part 2: Collect Information About a Target
 echo "Part 2: Information About a Target"
 echo "=================================="
 echo "[*] Active Hosts in Subnet ($SUBNET):"
 sudo nmap -sP $SUBNET   # Scanning to identify active host on the subnet. The -sP means we only want to check which hosts are active and ignores ports
 echo
 
 echo "[*] Service Scan on Target ($TARGET):"
 sudo nmap -sV $TARGET   # Scanning for open ports for the target, and determine what services are running from what port
 echo
 
 echo "[*] Vulnerability Scan on Target ($TARGET):"
 sudo nmap --script vuln -oN scan.txt $TARGET
 grep -B 2 -A 4 "VULNERABLE" scan.txt   # Checks for vulnerabilities (by running nmap vuln scripts) in the services running from open ports on the target
 echo
