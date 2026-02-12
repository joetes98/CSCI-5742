## **Lab 2 Report**
##### CSCI 5742: Cybersecurity Programming and Analytics, Spring 2026

<br>

**Name & Student ID**: Joseph Tesoriero, 111464271

---

## **Part 1: Comprehensive Nmap Scanning**

### **Task 1: Basic Network Discovery (Ping Scan)**

#### **Screenshot**:  
![Ping Scan](./screenshots/nmap_PE.png)
![Arp Scan](./screenshots/nmap_PR.png)

#### **Active Hosts and IP Addresses**:
192.168.10.1   
192.168.10.100  
192.168.10.103  
192.168.10.101  
---
ARP Scans are faster on larger networks due to arp being layer 2. They're also more reliable because they bypass firewalls but can only be used on local networks.

### **Task 2: SYN Scan (Stealth Scan)**

#### **Screenshot**:  
![SYN Scan](./screenshots/nmap_SS.png)

#### **Open Ports Detected**:  
  PORT     
21    
22   
23     
25     
53  
80   
111    
139    
445    
512    
513    
514    
1099  
1524  
2049  
2121  
3306   
5432   
5900   
6000  
6667   
8009   
8180  

#### **Explanation of SYN Scan's Stealth Advantage**: 
A SYN scan is both stealthier and faster than a normal TCP scan because it does not complete the full TCP handshake, the scan does not send the find ACK packet, which does not establish a full connection.

---

### **Task 3: TCP Connect Scan**

#### **Screenshot**:  
![TCP Scan](./screenshots/nmap_ST.png)

#### **Comparison with SYN Scan**:  
SYN scan and TCP Connect scan had the same output, however TCP scan does not require admin priviledge to run.

---

### **Task 4: Service Detection**

#### **Screenshot**: 
![Service Scan](./screenshots/nmap_SV.png) 

#### **Detected Services and Versions**:  
  Table of all services and versions  
  |PORT   |  STATE| SERVICE   |  VERSION|
| ----- | ----- | ------   | -------   |
21/tcp|   open|  ftp|         vsftpd 2.3.4|
22/tcp|   open|  ssh|        OpenSSH 4.7p1 Debian 8ubuntu1 (protocol 2.0)|
23/tcp|   open|  telnet|      Linux telnetd|
25/tcp|   open|  smtp |       Postfix smtpd|
53/tcp|   open|  domain|      ISC BIND 9.4.2|
80/tcp|   open|  http  |      Apache httpd 2.2.8 ((Ubuntu) DAV/2)|
111/tcp|  open|  rpcbind |    2 (RPC #100000)|
139/tcp|  open|  netbios-ssn| Samba smbd 3.X - 4.X (workgroup: WORKGROUP)|
445/tcp|  open|  netbios-ssn| Samba smbd 3.X - 4.X (workgroup: WORKGROUP)|
512/tcp|  open|  exec  |      netkit-rsh rexecd|
513/tcp|  open|  login |      OpenBSD or Solaris rlogind|
514/tcp|  open|  shell   |    Netkit rshd|
1099/tcp| open|  java-rmi |   GNU Classpath grmiregistry|
1524/tcp| open|  bindshell |  Metasploitable root shell|
2049/tcp| open|  nfs   |      2-4 (RPC #100003)|
2121/tcp| open|  ftp    |     ProFTPD 1.3.1|
3306/tcp| open|  mysql |      MySQL 5.0.51a-3ubuntu5|
5432/tcp| open|  postgresql|  PostgreSQL DB 8.3.0 - 8.3.7|
5900/tcp| open|  vnc||         VNC (protocol 3.3)|
6000/tcp| open|  X11|         (access denied)|
6667/tcp| open|  irc|         UnrealIRCd|
8009/tcp| open|  ajp13 |      Apache Jserv (Protocol v1.3)|
8180/tcp| open|  http  |      Apache Tomcat/Coyote JSP engine 1.1|

---

### **Task 5: OS Detection**

#### **Screenshot**:  
![OS Scan](./screenshots/nmap_O.png)

#### **Detected OS and Accuracy**:  
-O scan correctly detects which OS the host is running, and which version 2.6, but not many more details. It cannot tell which distribution of linux, or exactly which version. In the output, you can see that it detects the OS as version 2.6.9 - 2.6.33  

---

### **Task 6: Timing Profiles**

#### **Screenshot for T2 (Paranoid Mode)**: 
![T2 Scan](./screenshots/nmap_T2.png) 

#### **Screenshot for T3 (Normal Mode)**: 
![T3 Scan](./screenshots/nmap_T3.png)  

#### **Analysis of Timing Profiles**:  
The T2 scan and the T3 scan provided the same exact results, but T3 completed in about half the time (41.54 seconds vs 19.24 seconds)

T3 is a normal scan, T2 is slightly slower, but stealthier because it has a longer delay between each subsequent scan
---

### **Task 7: UDP Scan**

#### **Screenshot**: 
![UDP Scan](./screenshots/nmap_SU.png)  

#### **Open UDP Ports**:  
|PORT|STATE|SERVICE|
|----|-----|-------|
|53/udp|open|domain|
|68/udp|open/filtered|dhcpc|
|69/udp|open/filtered|tftp|

---

### **Task 8: Vulnerability Scan**

#### **8.1 General Vulnerability Scan (`--script vuln`)**
##### **Screenshot**: 
![Vuln Scan](./screenshots/nmap_vuln.png) 
##### **Summary**:  
Host script results:  
|_smb-vuln-ms10-054: false  
|_smb-vuln-ms10-061: false  
|_smb-vuln-regsvc-dos: ERROR: Script execution failed (use -d to debug)  
  
The scan did not detect MS10-054 or MS10-061 vulnerabilities.   
The regsvc DoS script failed to execute, so vulnerability status could not be determined. 
This script most likely failed to execute because regsvc is exclusive to Windows machines while the target uses Linux. 
  
  
However, other service vulnerabilities were detected. For example: 
  
ssl-poodle:   
|   VULNERABLE:  
|   SSL POODLE information leak  
|     State: VULNERABLE     
  
ssl-dh-params:  
|   VULNERABLE:  
|   Diffie-Hellman Key Exchange Insufficient Group Strength  
|     State: VULNERABLE   

ssl-ccs-injection:  
|   VULNERABLE:  
|   SSL/TLS MITM vulnerability (CCS Injection)  
|     State: VULNERABLE  
  
ftp-vsftpd-backdoor:   
|   VULNERABLE:  
|   vsFTPd version 2.3.4 backdoor  
|     State: VULNERABLE (Exploitable)  
  
##### **Answer to Questions**:
The two most critical vulnerabilities are ssl-ccs-injection and ftp-vsftpd-backdoor.  
  
<b>ssl-ccs-injection</b> is a Man in the Middle attack which triggers use of a zero  
length master key in certain OpenSSL-to-OpenSSL communications, and consequently hijack sessions or obtain sensitive information, via a crafted TLS handshake, aka the "CCS Injection" vulnerability.  
NMAP shows this as having a HIGH risk factor.  
  
<b>ftp-vsftpd-backdoor</b> is shown as "Exploitable" by NMAP and exploits the  
vsFTPd version 2.3.4 backdoor, which was reported on 2011-07-04.  
  
ftp-vsftpd-backdoor would be the most actionable fix first, as you would need to only update the vsFTPd version.  

---
#### **8.2 Vulners Vulnerability Scan (`--script vulners`)**
##### **Screenshot**: 
![Vulners Scan](./screenshots/nmap_vulners.png) 
##### **Summary**:  
##### **Answer to Questions**:  

---

#### **8.3 SMB Checks (139/445)**
##### **Screenshot**:  
##### **Summary**:  
##### **Answer to Questions**:  

---

#### **8.4 FTP Checks (21)**
##### **Screenshot**:  
##### **Summary**:  
##### **Answer to Questions**:  

---

#### **8.5 SSH Configuration Checks (22)**
##### **Screenshot**:  
##### **Summary**:  
##### **Answer to Questions**:  

---

#### **8.6 Web Server Enumeration (80)**
##### **Screenshot**:  
##### **Summary**:  
##### **Answer to Questions**:  

---

#### **8.7 HTTP Auth / Default Accounts (80)**
##### **Screenshot**:  
##### **Summary**:  
##### **Answer to Questions**:  


---

### **Task 9: Banner Grabbing**

#### **Screenshot**:  

#### **Extracted Banner**:  
  *Document the banner retrieved from port 80 and its significance.*

---

### **Part 1 Summary and Analysis**


---

## **Part 2: Python Port Scanner Development**

### **Task 1: TCP Scanner**

#### **Screenshot**:  

#### **Answers to Questions**:  
Why do we need to create a socket using socket.AF_INET and socket.SOCK_STREAM? 
socket.AF_INET means the socket will use IPv4 and  socket.SOCK_STREAM means to use a TCP connection.  
  
<b>What does settimeout(1) do for the TCP socket?</b>  
The timeout argument will throw an error if a packet is not sent/received in 1 second which allows our scanner to do some action if not connection is established or data received.
  
<b>What types of exceptions might occur in the except block?</b>  
Either a timeout exception will occur from settimeout() or a connect() will fail to connect and trigger an exception.  
  
<b>Why is it important to handle exceptions in network programming?</b>    
It is important to handle exceptions in network proramiming because you cannot perfectly predict the behavior of a system, so it is useful to handle exceptions when unwanted behevior occurs.  

<b>Why do we check for command-line arguments using len(sys.argv)?</b>  
len(sys.argv) is the number of arguments passed from the CLI. The minimum value is 1, where the only arguement is the filename. Checking the length of the arguement arrau ensures that the correct amount of arguments are passed into out script in order to execute.      
  
<b>What happens if no arguments are passed to the script?</b>    
If no arguments are passed into the script, then the script will exit.  
  
<b>Why do we loop through the port range (1, 1024)? What are these ports called?</b>    
We scan ports 1-1024 because these are the well known and priviledged ports
used by major services.  

<b>Does running this script require sudo? Why or why not?</b>   
This script does not require sudo because TCP does not require admin priviledges.    
  



---

### **Task 2: UDP DNS Port Scanner**

#### **Screenshot**:  

#### **Answers to Questions**:  

---

### **Part 2 Summary and Analysis**

---

## **Part 3: Wireshark Analysis of Scanning Traffic**

### **Task 1: Setup Wireshark for Packet Capture**

#### **Screenshot**:  

---

### **Task 2: Analyze SYN Scan Traffic**

#### **Screenshot (SYN Packets)**:  

#### **Screenshot (SYN-ACK and RST Responses)**:  

#### **Answers to Questions**:  

---

### **Task 3: Inspect UDP DNS Scanning Traffic**

#### **Screenshot (UDP Packets)**:  

#### **Screenshot (DNS Responses/ICMP Errors)**:  

#### **Answers to Questions**:  

---
### **Task 4: Inspect HTTP Traffic**

#### **Screenshot 1 (POST capture)**:  

#### **Screenshot 2 (TCP Stream capture)**:  

#### **Answers to Questions**:  

---

### **Part 3 Summary and Analysis**

---

## **Part 4: Web Scanning with Nikto (Extra Credit)**

### **Task 1: Nikto Scan**

#### **Screenshot**:  

#### **Significance of Output**:  

---

### **Task 2: Nikto vs. Nmap HTTP Scans**

#### **Screenshot (Nmap HTTP Script)**:  

#### **Comparison Summary**:  

---

### **Part 4 Summary and Analysis**

