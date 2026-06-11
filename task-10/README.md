# Task 10: Network Security Assessment Report

## Overview

This deliverable contains a comprehensive network security assessment conducted on a simulated internal test network (`10.10.50.0/24`). The assessment combines active scanning (Nmap) with passive traffic analysis (Wireshark) to identify vulnerabilities, misconfigurations, and security weaknesses.

## Deliverables

| File | Description |
|------|-------------|
| `network_security_assessment.md` | Full security assessment report with executive summary, scope, methodology, findings, risk analysis, and remediation recommendations |
| `nmap_results.txt` | Conceptual Nmap scan results showing host discovery, port/service detection, OS fingerprinting, and NSE vulnerability scripts |
| `wireshark_capture.pcap` | Conceptual Wireshark capture analysis detailing protocol breakdown, sensitive data in transit, and traffic reconstruction |
| `demo_video_script.md` | Script for an 8–12 minute demo video demonstrating the assessment process from scanning to report writing |

## Key Findings

- **Critical:** Telnet active with default credentials; HTTP login transmitting plaintext passwords.
- **High:** SMBv1 (EternalBlue-susceptible); outdated OpenSSH with known exploits; SNMP public community string; anonymous FTP access.
- **Medium:** Open DNS resolver; weak TLS ciphers.
- **Low:** Verbose service banners; non-standard SSH ports.

## Top Recommendations

1. **Disable Telnet** and use SSHv2 exclusively.
2. **Enforce HTTPS** with TLS 1.2+ and HSTS.
3. **Disable SMBv1** and patch for MS17-010.
4. **Update OpenSSH** and disable weak ciphers.
5. **Restrict SNMP** to read-only with strong community strings.
6. **Implement network segmentation** and intrusion detection.
7. **Adopt a formal patch management program.**

## Tools Referenced

- **Nmap 7.95** — Port scanning, service/OS detection, NSE vulnerability scripts
- **Wireshark 4.4** — Packet capture, protocol analysis, file extraction
- **Metasploit** — Selective vulnerability verification
- **Nikto** — Web server fingerprinting

## Notes

This is a conceptual simulation for educational purposes. All IP addresses, hostnames, and captured credentials are fictional and used solely to demonstrate the structure and content of a professional network security assessment.
