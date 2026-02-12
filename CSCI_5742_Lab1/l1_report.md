## **Lab 1 Report**
#### CSCI 5742: Cybersecurity Programming and Analytics, Spring 2026

<br>

**Name & Student ID**: Joseph Tesoriero, 111464271


---

## **Part 1: Linux and Bash**


### **Screenshots**:

![Text](final_output.png?raw=true "Final Output of Script")  
*Figure 1: Final Output of Script*  
This screenshot shows confirmation of the basic_security.sh script running successfully in the terminal.    
  
  
![Text](nmap_sP.png?raw=true "nmap -sP")  
*Figure 2: nmap -sP*  
This screenshot is the output of "sudo nmap -sP", which displays the active hosts on the subnet.  
  
  
![Text](nmap_sV.png?raw=true "nmap -sV")  
*Figure 3: nmap -sV*  
This screenshot is the output of "sudo nmap -sV", which scans for open ports on the target, and determines what services are running are on which ports.  
   
![Text](nmap_script_vuln1.png?raw=true "nmap --script vuln")
![Text](nmap_script_vuln2.png?raw=true "nmap --script vuln")   
*Figure 4-5: nmap --script vuln*  
This screenshot is the output of "nmap --script vuln", which diplays the vulnerabilities found on the target machine when running the vulnerability scripts.


### **Summary and Analysis**

##### 1. **Purpose of the Script**:
The overall purpose of the script is to perform reconnaissance on the target machine through the technique of active scanning.  
Part 1 of the script runs the commands "uname -a", "ip addr show", "arp -a", and "sudo netstat -tuln" which displays information about the machine running the script such as system/kernal information, network interfaces/ip addressses, the ARP table, and any open ports.  
Part 2 of the script focuses on performing reconnaissance on the target machine. We run the commands "nmap -sP", "nmap -sV", and "nmap --script vuln". These commands will scan for any active host on the subnet, so in this case both the attack VM and target VM respond. Then the script will scan identify the open ports of the target machine, and determine what services are running from these ports. Finally we execute the vulnerability scripts, to determine what systems and services are vulnerable on the target machine.
   
##### 2. **Challenges Faced**:
A challenge initially faced was my local machine running the script was not able to reach the target machine, but I resolved this by resetting the network manager on the local machine.  
Another challenge was with the output of the vulnerability script "_smb-vuln-regsvc-dos: ERROR: Script execution failed (use -d to debug)".  Initially I thought this was an error with the script, but after further research, this is the expected output because "smb-vuln-regsvc-dos" only succeeds when the target is a Windows machine.
   
##### 3. **Extensions Added**:
Additionally commands were added with the "sudo nmap --script vuln" command. This was changed to:  
"sudo nmap --script vuln -oN scan.txt $TARGET"  
"grep -B 2 -A 4 "VULNERABLE" scan.txt"  
which outputs the results of the scan to scan.txt, then uses greps to grab the information about any found vulnerabilities.

---

## **Part 2: CTI Training with MITRE ATT&CK**

### Mapping (5 Behaviors)

#### **Behavior 1**
- **Behavior**:  
   "Exploitation of Weak Authentication Controls: Attackers leveraged stolen credentials from poorly protected accounts and exploited flaws in authentication modules, such as vulnerabilities within token generation mechanisms, to impersonate administrative users"

- **Mapping Process**:
  1. **Tactic**: Privilege Escalation  
     - Objective: The adversary is trying to gain higher-level permissions.
  2. **Technique**: Access Token Manipulation (T1134)  
     - Sub-Technique: Make and Impersonate Token (T1134.003)
  3. **Justification**:  
     The report explains that attacker leveraged stolen credentials to exploit vulnerabilities within token generation mechanisms, which aligns with the description of T1134.003 -> "For example, if an adversary has a username and password but the user is not logged onto the system the adversary can then create a logon session for the user using the LogonUser function"


#### **Behavior 2**
- **Behavior**:  
   "Memory injection techniques ensured payloads were injected directly into running processes, avoiding disk-based forensic analysis. This combination of techniques provided attackers with stealthy and continuous access to interconnected systems, facilitating further exploitation and exfiltration. Credentials harvested from ICS systems facilitated access to interconnected domains. Utilities inherent to Windows environments, such as Remote Desktop Protocol (RDP) and PowerShell, allowed attackers to navigate undetected. Web shells deployed throughout the network provided redundant access points, ensuring resilience against potential countermeasures."

- **Mapping Process**:
  1. **Tactic**: Lateral Movement  
     - Objective: The adversary is trying to move through your environment.
  2. **Technique**: Remote Services (T1021)
     - Sub-Technique: Remote Desktop Protocol (T1021.001)
  3. **Justification**:  
     The report directly confirms that the tools used by the attacker enabled lateral movement throughout the network. Specifically the described the use of Remote Desktop Protocol (RDP) to navigate the system undetected. This can also fall under the tactic of Defense Evasion - Valid Account (T1078)


#### **Behavior 3**
- **Behavior**:  
   "Data exfiltration relied on robust encryption mechanisms, such as TLS 1.3, to safeguard communication channels. The attackers employed HTTPS for secure data transmission, enhancing legitimacy by mimicking routine network traffic. Real-time command-and-control (C2) operations were executed over WebSocket protocols, providing low-latency interactions and ensuring bidirectional communication between compromised systems and remote servers"

- **Mapping Process**:
  1. **Tactic**: Exfiltration 
     - Objective: The adversary is trying to steal data.
  2. **Technique**: Exfiltration Over C2 Channel (T1041)
     - Sub-Technique: No sub-technique available
  3. **Justification**:  
      The report details data exfiltration mechanics, specifically by using TLS 1.3 to secure and encrypt the data as well as the use of C2 operations executed over WebSocket protocols in order to send the data. This aligns directly with T1041 due to the attacker using an existing C2 channel to send the stolen data.


#### **Behavior 4**
- **Behavior**:  
   "Files targeted for exfiltration were split into small fragments to evade detection by intrusion detection systems (IDS). Each fragment was encrypted with AES-256, Base64-encoded, and disguised as regular API requests. This fragmentation was combined with randomized transmission intervals, preventing anomaly detection systems from identifying unusual data transfer patterns. For instance, packet headers were tailored to resemble routine application-layer traffic, further complicating detection efforts."
   
- **Mapping Process**:
  1. **Tactic**: 
     - Objective: Defense Evasion
  2. **Technique**: Obfuscated Files or Information (T1027)
  3. **Justification**:  
      This behavior aligns with Obfuscated Files or Information (T1027) because the adversary not only split the data into smaller fragments in order reduce the likelihood of detection, but encrypted fragments, disguised them as API requests, and randomized transmission intervals in order to further prevent detection.
      

#### **Behavior 5**
- **Behavior**:  
   "LITTLELAMB.WOOLTEA leveraged a novel method to target the factory reset process of ICS devices. By embedding itself into the factory reset partition (e.g., /dev/md5), the malware attempted to persist even after a complete system reset.
   Although these attempts were occasionally thwarted by encryption key mismatches in updated systems, the technique demonstrated the attackers' deep understanding of ICS firmware and update processes"
  
- **Mapping Process**:
  1. **Tactic**:  Persistence
     - Objective: The adversary is trying to maintain their foothold.
  2. **Technique**: Boot or Logon Autostart Execution (T1547)
     - Sub-Technique: Registry Run Keys / Startup Folder (T1547.001)
  3. **Justification**:
      The adversary is trying to develop persistence by injecting malware into the factory reset protocol of the system. This way the adversary maintained access to the system even after a factory reset of the device. This does not directly map to T1547.001, but is similar as the attacker injected malware that runs on the reset/startup of the system.


### **Summary and Analysis**

##### 1. **Key Adversarial Behaviors**:
The key adversarial behaviors discussed in the above mappings include privilege escalation, lateral movement, exfiltration, defense evasion, and persistence.  
The adversary used stolen credentials and vulnerable token generation for privilege escalation. Both remote desktop protocol and powershell was leveraged to navigate throughout the network undetected, which is an example of lateral movement.  
Data exfiltration was done by using TLS 1.3 to safeguard their communications, and command-and-control operations over WebSocket protocols to send data. The adversary also split data into smaller fragments, encrypted these fragments, then disguised them as API requests as a form of defense evasion. Finally persistence was maintained by injecting malware into the factory reset process of some devices. These key behaviors show that the main object in this attack was to infiltrate and navigate the network undetected, and to exfiltrate important company data.
   
##### 2. **Challenges in Mapping Behaviors**:
One challenge in mapping was that some behaviors could map to more than one tactics/techniques. For example, behavior 1 was mapped to the technique of "Access Token Manipulation" due to the adversary exploiting weaknesses in token generation mechanisms. However, this can also be placed under the technique "Valid Accounts" due to the abuse of existing account credentials.  
Another challenge faced was ambiguity in the report. For example, behavior 3 was mapped to Exfiltration - Exfiltration Over C2 Channel (T1041). However, I initially could not decide which technique it mapped to, due to there being multiple technique which involve exfiltration using c2 channels (T1040.001, T1040.002, T1040.003, T1041)
Finally, as someone new to cybersecurity, many of the technical terms and technologies are unfamiliar, which makes it difficult to map to the exact technique/subtechnique in some cases.
   
##### 3. **Insights and Lessons Learned**:
 Mapping adversarial behavior is an affective exercise because it gives exposure to some of the common tactics and techniques used by attackers. Cyberattacks will use the most effective tactics available to infiltrate a network/system. If you are familiar with the main tactics, and how these tactics are effective, then it will be easier defend against these attacks. By reviewing and learning these common techniques and tactics, my overall knowledge of CTI increased as it showed not only how these attacks are executed, but for what purpose they are executed as well. This experience is applicable in the real world because Mitre Att&ck is a knowledge base of adversary tactics and techniques. Many future cyberattacks will involve these techniques, and mitre allows the defense to stay prepared.