# Network Security Assessment Report

**Assessment Date:** June 1, 2026  
**Prepared By:** Security Assessment Team  
**Classification:** Confidential  

---

## 1. Executive Summary

A comprehensive network security assessment was conducted on the internal test network (10.10.50.0/24) to identify vulnerabilities, misconfigurations, and security weaknesses. The assessment employed both passive and active reconnaissance techniques, including port scanning with Nmap and traffic analysis with Wireshark.

### Key Findings

| Severity | Count | Description |
|----------|-------|-------------|
| **Critical** | 2 | Telnet service active with default credentials; unencrypted HTTP login form transmitting plaintext passwords |
| **High** | 4 | SMBv1 enabled on two hosts; outdated OpenSSH versions; SNMP with public community string; anonymous FTP access |
| **Medium** | 3 | Open DNS resolver; excessive ICMP responses; missing DHCP snooping |
| **Low** | 5 | Inconsistent host naming conventions; non-standard SSH ports; verbose service banners |

### Summary of Recommendations

- Disable Telnet and migrate all remote administration to SSHv2 with key-based authentication.
- Enforce HTTPS across all web interfaces and implement HSTS headers.
- Disable SMBv1 and upgrade SMB to version 3.x on all Windows hosts.
- Apply vendor security patches for OpenSSH, Samba, and the HTTP server.
- Restrict SNMP to read-only and change community strings from the default "public".
- Implement network segmentation and egress filtering.

---

## 2. Scope of Assessment

### In-Scope

| Subnet | Purpose | Hosts Scanned |
|--------|---------|---------------|
| 10.10.50.0/24 | Internal test LAN | 254 IPs |
| 10.10.50.1 | Gateway / Router | 1 |
| 10.10.50.10–20 | Server segment | 11 |
| 10.10.50.100–150 | Workstation segment | 51 |

### Out-of-Scope

- External (internet-facing) IP ranges.
- Wireless network assessment (802.11 audit).
- Physical security and social engineering.
- Web application penetration testing (limited to network-layer review).

### Assessment Type

- **Black-box** (no prior credentials or network knowledge provided).
- Performed during business hours over a 3-day window.

### Tools Used

| Tool | Purpose |
|------|---------|
| Nmap 7.95 | Port scanning, service/version detection, OS fingerprinting, NSE scripts |
| Wireshark 4.4 | Passive traffic capture and protocol analysis |
| Metasploit (auxiliary) | Selective vulnerability verification |
| Nikto | Web server fingerprinting |
| Custom Python scripts | Banner grabbing, brute-force simulation |

---

## 3. Methodology

### Phase 1: Reconnaissance (Passive)

- **Network discovery** via ICMP sweep to identify live hosts.
- **Traffic capture** with Wireshark on the network gateway span port for 24 hours to enumerate protocols, endpoints, and unencrypted data in transit.

### Phase 2: Scanning (Active)

- **Host Discovery:** Nmap `-sn` ping sweep of the entire /24 subnet.
- **Port Scanning:** Full TCP SYN scan (`-sS`) against all 65,535 ports on each live host. Common ports were scanned first, followed by full-range scans on servers.
- **Service Detection:** Nmap `-sV` with version-intensity set to 7.
- **OS Detection:** Nmap `-O` against responsive hosts.
- **Script Scanning:** Nmap NSE (`-sC`) ran vulnerability and discovery scripts such as `smb-vuln-*`, `http-enum`, `ssl-enum-ciphers`, and `dns-recursion`.

### Phase 3: Traffic Analysis (Passive)

- Wireshark captures were filtered for authentication traffic, cleartext protocols (HTTP, FTP, Telnet, SMBv1), and DNS queries.
- TLS handshakes were reviewed for weak cipher suites and expired certificates.
- Extracted objects (HTTP files, SMB files) were examined for sensitive data leakage.

### Phase 4: Verification & Reporting

- Confirmed vulnerabilities using non-intrusive exploit modules.
- Correlated Nmap and Wireshark findings to eliminate false positives.
- Documented all findings with evidence and remediation steps.

---

## 4. Findings

### Finding F-01: Telnet Service Enabled (Critical)

- **Host:** 10.10.50.12:23
- **Service:** Telnet (Linux)
- **Evidence:** Nmap confirmed port 23/TCP open with banner `"Ubuntu 20.04 Telnetd"`. Wireshark captured plaintext credentials (username: `admin`, password: `password123`) during a login session.
- **Risk:** Man-in-the-middle attacks, credential theft, full host compromise.

### Finding F-02: Plaintext HTTP Login Form (Critical)

- **Host:** 10.10.50.10:80
- **Service:** Apache HTTPD 2.4.29
- **Evidence:** Nmap NSE script `http-form-finder` located a login form at `/admin/login.php` submitting credentials over HTTP. Wireshark capture confirmed credentials in cleartext within POST bodies.
- **Risk:** Session hijacking and credential interception by any user on the same subnet.

### Finding F-03: SMBv1 Enabled (High)

- **Hosts:** 10.10.50.14, 10.10.50.15
- **Service:** Microsoft SMBv1
- **Evidence:** Nmap NSE script `smb-protocols` returned `"SMBv1: Enabled"`. The `smb-vuln-ms17-010` script reported positive for EternalBlue vulnerability on both hosts.
- **Risk:** Remote code execution via EternalBlue; wormable propagation across the network.

### Finding F-04: OpenSSH Outdated Version (High)

- **Host:** 10.10.50.11:22
- **Service:** OpenSSH 6.9 (Ubuntu)
- **Evidence:** Nmap version detection reported OpenSSH 6.9, which is end-of-life and vulnerable to CVE-2020-15778 (command injection).
- **Risk:** Unauthenticated command injection in SCP protocol.

### Finding F-05: SNMP Public Community String (High)

- **Host:** 10.10.50.13:161
- **Service:** SNMP (public)
- **Evidence:** Nmap NSE script `snmp-info` successfully queried system information using community string "public". Wireshark showed SNMP traffic in plaintext.
- **Risk:** Network topology disclosure, device configuration extraction, denial-of-service amplification.

### Finding F-06: Anonymous FTP Access (High)

- **Host:** 10.10.50.16:21
- **Service:** vsFTPd 3.0.3 (anonymous login enabled)
- **Evidence:** Nmap confirmed anonymous login permitted. Wireshark captured a file transfer of a backup archive (`backup_2026-05-31.zip`) from the FTP data channel.
- **Risk:** Unauthorized access to sensitive files; data exfiltration.

### Finding F-07: Open DNS Resolver (Medium)

- **Host:** 10.10.50.17:53
- **Service:** BIND 9.16
- **Evidence:** Nmap NSE script `dns-recursion` confirmed the resolver accepts recursive queries from external sources.
- **Risk:** DNS amplification DDoS attack participation; cache poisoning.

### Finding F-08: Weak TLS Ciphers (Medium)

- **Host:** 10.10.50.10:443
- **Service:** HTTPS (Apache)
- **Evidence:** Nmap script `ssl-enum-ciphers` reported support for RC4 and 3DES ciphers. Wireshark confirmed a TLS 1.1 handshake using RC4-SHA.
- **Risk:** Decryption of secure traffic by attackers with network access.

### Finding F-09: Verbose Service Banners (Low)

- **Hosts:** Multiple
- **Evidence:** Nmap banner grabbing revealed exact OS versions, kernel builds, and application versions across 12 hosts.
- **Risk:** Attackers gain precise software versions to target known exploits.

### Finding F-10: Non-Standard SSH Port (Low)

- **Host:** 10.10.50.18:2222
- **Service:** SSH on non-standard port
- **Evidence:** Full TCP port scan revealed SSH running on TCP 2222.
- **Risk:** Security-by-obscurity provides negligible protection; may indicate unauthorized service.

---

## 5. Risk Analysis

### Risk Scoring Methodology

Each finding was scored using a modified CVSS 3.1 framework considering:

- **Impact:** Data confidentiality, integrity, and availability.
- **Likelihood:** Ease of exploitation, network accessibility, and exploit availability.
- **Context:** Host function, data sensitivity, and network exposure.

### Risk Matrix

| Finding | CVSS Score | Impact | Likelihood | Risk Level |
|---------|-----------|--------|------------|------------|
| F-01 (Telnet) | 9.8 | High | Very High | **Critical** |
| F-02 (HTTP Login) | 9.1 | High | High | **Critical** |
| F-03 (SMBv1) | 8.5 | High | High | **High** |
| F-04 (Old OpenSSH) | 8.0 | High | Medium | **High** |
| F-05 (SNMP public) | 7.5 | Medium | High | **High** |
| F-06 (Anonymous FTP) | 7.5 | Medium | High | **High** |
| F-07 (Open DNS) | 6.5 | Low | High | **Medium** |
| F-08 (Weak Ciphers) | 5.9 | Medium | Medium | **Medium** |
| F-09 (Banners) | 2.5 | Low | Low | **Low** |
| F-10 (Non-std SSH) | 2.0 | Low | Low | **Low** |

### Attack Scenarios

1. **Telnet + HTTP credential harvesting:** An attacker on the LAN captures plaintext credentials from Telnet and HTTP traffic, then uses them to pivot to the domain controller.
2. **EternalBlue worm:** SMBv1 hosts are compromised by a worm that spreads laterally, encrypting all reachable Windows workstations.
3. **DNS amplification:** The open DNS resolver is abused in a reflected DDoS attack targeting an external third party, leading to the organization's IP being blacklisted.

---

## 6. Recommendations

### Immediate Remediation (0–30 Days)

| Priority | Finding | Recommendation |
|----------|---------|---------------|
| P1 | F-01, F-02 | **Disable Telnet.** Migrate all remote administration to SSHv2 with key-based authentication. Enforce HTTPS with TLS 1.2+ on the web server. Redirect all HTTP traffic to HTTPS. |
| P1 | F-03 | **Disable SMBv1** via Group Policy on all hosts. Apply MS17-010 patch. Restrict SMB to SMBv3 where possible. |
| P1 | F-05 | **Change SNMP community strings.** Restrict SNMP to read-only from management IPs only. Use SNMPv3 with encryption. |
| P2 | F-04 | **Upgrade OpenSSH** to version 9.x or later. Apply vendor security patches immediately. |
| P2 | F-06 | **Disable anonymous FTP.** Move all file transfers to SFTP or SCP. |

### Short-Term Improvements (30–90 Days)

| Finding | Recommendation |
|---------|---------------|
| F-07 | Restrict DNS recursion to authorized internal resolvers only. Implement response rate limiting. |
| F-08 | Disable RC4, 3DES, and TLS 1.0/1.1. Enforce TLS 1.3 with strong cipher suites (ECDHE+AES-GCM). |
| F-09 | Configure minimal service banners across all network devices. Disable unnecessary information disclosure. |

### Long-Term Security Enhancements (90+ Days)

- **Network Segmentation:** Implement VLANs to separate server, workstation, DMZ, and guest traffic. Enforce firewall rules between segments.
- **Intrusion Detection:** Deploy Suricata or Snort to monitor for SMB exploitation, DNS abuse, and credential harvesting.
- **Logging & SIEM:** Centralize logs from all network devices. Configure alerts for authentication failures, port scans, and anomalous traffic patterns.
- **Patch Management:** Establish a formal patch management program with monthly scanning using OpenVAS or Nessus.
- **Zero Trust Architecture:** Move toward identity-based access controls, micro-segmentation, and continuous authentication.

---

## 7. Appendices

### Appendix A: Host Inventory

| IP Address | Hostname | OS | Key Open Ports |
|------------|----------|----|----------------|
| 10.10.50.1 | gateway.local | Cisco IOS | 22, 443 |
| 10.10.50.10 | web-01.local | Ubuntu 20.04 | 80, 443 |
| 10.10.50.11 | mail-01.local | Ubuntu 18.04 | 22, 25, 143 |
| 10.10.50.12 | legacy-srv.local | Ubuntu 20.04 | **23**, 22 |
| 10.10.50.13 | monitor-01.local | Windows Server 2019 | **161**, 443 |
| 10.10.50.14, .15 | dc-01, dc-02.local | Windows Server 2016 | **445**, 139, 389 |
| 10.10.50.16 | ftp-01.local | CentOS 7 | **21**, 22 |
| 10.10.50.17 | dns-01.local | Ubuntu 20.04 | **53**, 22 |
| 10.10.50.100 | ws-001.local | Windows 10 | 3389, 445 |

### Appendix B: Nmap Command Reference

```bash
# Host discovery
nmap -sn 10.10.50.0/24 -oA discovery

# Full TCP scan (servers)
nmap -sS -p- -T4 -A -O 10.10.50.10-20 -oA full_scan

# Vulnerability scripts
nmap -sS -p 445 --script smb-vuln-* 10.10.50.14-15 -oA smb_vuln

# Service and version detection
nmap -sV -sC -p 1-1024 --version-intensity 7 10.10.50.10-20 -oA version_scan
```

### Appendix C: Wireshark Filters Used

```text
# Capture plaintext credentials
http.request.method == POST || telnet || ftp.request.command == USER

# SMBv1 traffic detection
smb || smb2

# DNS queries
dns

# TLS version and cipher inspection
tls.handshake.type == 2

# ARP spoofing detection
arp.duplicate-address-frame
```

---

## 8. Sign-Off

| Role | Name | Signature | Date |
|------|------|-----------|------|
| Lead Assessor | [Name] | | June 1, 2026 |
| Security Manager | [Name] | | June 1, 2026 |
| IT Operations Lead | [Name] | | June 1, 2026 |

---

*This report contains confidential information intended solely for the authorized recipients. Unauthorized distribution or reproduction is prohibited.*
