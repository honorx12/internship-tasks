# Demo Video Script: Conducting a Network Security Assessment and Writing a Report

**Title:** Conducting a Network Security Assessment and Writing a Report  
**Duration:** 8–12 minutes  
**Target Audience:** IT professionals, system administrators, junior security analysts  
**Format:** Screen recording with voiceover, slides interspersed

---

## SECTION 1: Introduction (0:00 – 1:30)

### Visual
- **Slide 1:** Title screen — "Conducting a Network Security Assessment and Writing a Report"
- **Slide 2:** Agenda:
  1. What is a Network Security Assessment?
  2. Active Reconnaissance with Nmap
  3. Passive Traffic Analysis with Wireshark
  4. Compiling the Report
  5. Key Takeaways

### Script (Spoken Dialogue)
"We'll walk through a complete network security assessment from start to finish — scanning a target network with Nmap, capturing traffic with Wireshark, and then compiling the findings into a professional security report.

A network security assessment is a systematic evaluation of an organization's network infrastructure to identify vulnerabilities, misconfigurations, and security gaps. Unlike a full penetration test, an assessment focuses on discovery and analysis rather than active exploitation.

Our target network today is the internal subnet `10.10.50.0/24` — a simulated test LAN with a mix of servers and workstations. We'll begin with active reconnaissance."

---

## SECTION 2: Nmap Host Discovery (1:30 – 3:00)

### Visual
- **Screen recording:** Terminal window
- Type and run: `nmap -sn 10.10.50.0/24`
- Highlight the output showing 24 hosts up, MAC addresses, and manufacturers

### Script (Spoken Dialogue)
"First, we need to find live hosts on the network. We use Nmap's ping sweep with the `-sn` flag. This sends ICMP echo requests, TCP SYN to port 443, TCP ACK to port 80, and ICMP timestamp requests — any one of these responses tells us the host is alive.

Here we see 24 hosts are up out of 256 IPs. We also get MAC addresses, which tell us the manufacturer — Cisco for the gateway, Microsoft for the Windows servers, and several Linux devices. This gives us our initial attack surface.

Notice there are more hosts than expected from the asset inventory — this could indicate rogue devices. We save this output for the report."

### Visual Cue
- Circle the "24 hosts up" line
- Annotate a MAC-to-manufacturer mapping on screen

---

## SECTION 3: Nmap Port & Service Scanning (3:00 – 5:00)

### Visual
- **Screen recording:** Terminal window
- Run: `nmap -sV -sC -O -p 1-1024 10.10.50.10-20`
- Show the output scrolling past — open ports, service versions, OS guesses
- Cut to a second scan: `nmap -p- --script smb-vuln-* 10.10.50.14-15`
- Highlight "VULNERABLE" result for EternalBlue

### Script (Spoken Dialogue)
"Now we do a detailed scan on our server segment. We use `-sV` for version detection, `-sC` for default NSE scripts, and `-O` for OS fingerprinting.

Look at host `10.10.50.11` — OpenSSH 6.9p1 is running. This version is end-of-life and has CVE-2020-15778, a command injection vulnerability. That's a high-severity finding.

Host `10.10.50.12` has Telnet on port 23 — and we can see the banner confirms it's Ubuntu's telnetd. Telnet transmits everything in plaintext, including passwords. That's critical.

Next, we run targeted vulnerability scripts. We point Nmap's SMB vulnerability scripts at the domain controllers, and — there it is — both `10.10.50.14` and `10.10.50.15` are flagged as vulnerable to MS17-010, known as EternalBlue. This is the same exploit used by WannaCry.

We also run `ssl-enum-ciphers` against the web server and see that RC4 and 3DES are supported — weak ciphers that should be disabled immediately."

### Visual Cue
- Red highlight on "VULNERABLE" in the NSE output
- Callout box: "EternalBlue (MS17-010) — CVSS 8.5"
- Show OpenSSH banner grab in detail

---

## SECTION 4: Wireshark Traffic Capture & Analysis (5:00 – 7:30)

### Visual
- **Screen recording:** Wireshark interface
- Show the main window with packets scrolling
- Apply display filter: `http.request.method == POST`
- Click on a POST packet, show "Follow TCP Stream"
- Reveal credential body: `username=admin&password=password123`

### Script (Spoken Dialogue)
"Now we switch to passive analysis with Wireshark. We've captured 24 hours of traffic from a SPAN port on the core switch. With over 2 million packets, we need to filter strategically.

We start by looking for cleartext credentials. The filter `http.request.method == POST` shows us web form submissions. We follow the TCP stream and — immediately — we see a login with `username=admin` and `password=password123` sent in plaintext over HTTP. In a real environment, an attacker on the same network could capture this with ARP spoofing.

Next, let's look at Telnet traffic. We apply the `telnet` display filter and follow the stream. Here we can reconstruct an entire administrative session — the user logged in as admin, then elevated to root with sudo, and we can see every keystroke, including the root password."

### Visual Cue
- Zoom in on the TCP stream showing credentials
- Create a split screen showing Telnet stream on one side and typed commands on the other
- Briefly show the Protocol Hierarchy Statistics window

### Visual (continued)
- Switch to: Statistics > Protocol Hierarchy
- Point out HTTP at 37% of traffic, Telnet at 0.5%, SMB at 12.9%
- Show DNS filter: `dns` — show internal hostnames leaking

### Script (Spoken Dialogue)
"We also look at DNS queries. The filter `dns` reveals internal hostnames like `dc-01.local` and `hr-portal.internal` — useful for an attacker mapping the network.

The protocol hierarchy shows that HTTP dominates at 37% of all traffic. In a well-secured network, most of that should be HTTPS. The 0.5% Telnet and 1.9% FTP traffic might look small, but any cleartext administrative protocol is unacceptable.

We also extract objects from the capture. Wireshark's Export Objects feature pulls out files transferred over HTTP, SMB, and FTP. We found a backup archive from the FTP server containing database dumps with customer PII — this is a data breach scenario."

### Visual Cue
- Show Export Objects dialog with extracted files list
- Open extracted backup file to show database contents

---

## SECTION 5: Compiling Findings into the Security Report (7:30 – 10:00)

### Visual
- **Slide 3:** Report structure overview
- **Screen recording:** Markdown file being edited
- Show sections: Executive Summary, Findings Table, Risk Matrix, Recommendations
- Type in a finding entry

### Script (Spoken Dialogue)
"With both scanning and capture analysis complete, we compile everything into a structured report. The report has these key sections:

1. **Executive Summary** — A high-level overview for management, including a findings count by severity and the top three remediation actions.

2. **Scope** — What was tested and what was out of scope. This sets expectations and prevents scope creep.

3. **Methodology** — How we performed the assessment. This adds credibility and enables reproducibility.

4. **Findings** — Each vulnerability gets its own entry with host, service, evidence, and risk level. We merge evidence from both Nmap and Wireshark — for example, Nmap says Telnet is open, and Wireshark proves passwords are being sent in the clear.

5. **Risk Analysis** — We score each finding using CVSS 3.1 and plot them on a risk matrix.

6. **Recommendations** — Actionable remediation steps, prioritized by urgency. We organize these into Immediate (0–30 days), Short-Term (30–90 days), and Long-Term (90+ days).

7. **Appendices** — Command references, Wireshark filter cheat sheets, and a host inventory table."

### Visual Cue
- Show the final rendered report in a viewer
- Highlight the connection between Nmap evidence and Wireshark evidence in a single finding
- Scroll through the risk matrix table

---

## SECTION 6: Key Findings Walkthrough (10:00 – 11:00)

### Visual
- **Slide 4:** Summary table of findings

| Finding | Severity | Evidence Source |
|---------|----------|----------------|
| Telnet + Default Creds | Critical | Nmap + Wireshark |
| HTTP Plaintext Login | Critical | Wireshark |
| SMBv1 / EternalBlue | High | Nmap NSE |
| Outdated OpenSSH | High | Nmap version |
| SNMP Public String | High | Nmap + Wireshark |
| Anonymous FTP | High | Nmap + Wireshark |
| Open DNS Resolver | Medium | Nmap NSE |

### Script (Spoken Dialogue)
"Let's review the top findings quickly:

- **Two critical issues:** Telnet with default credentials and an HTTP login form transmitting passwords in plaintext. Either of these alone could lead to full network compromise.
- **Four high-severity issues:** SMBv1 susceptible to EternalBlue, an outdated OpenSSH version with a known command injection, SNMP configured with the default public community string, and anonymous FTP access exposing sensitive backup data.
- **Medum issues** include an open DNS resolver that could be used in amplification attacks and weak TLS ciphers on the web server.

The key insight here is that no single tool tells the whole story. Nmap tells us a service is running; Wireshark tells us it's being actively used insecurely. Together, they provide the evidence needed to prioritize remediation."

### Visual Cue
- Animate findings appearing one by one
- Use red/amber/green color coding for severity

---

## SECTION 7: Recommendations & Takeaways (11:00 – 12:00)

### Visual
- **Slide 5:** Top 5 Recommendations
  1. Kill Telnet — use SSHv2 with keys
  2. Enforce HTTPS with TLS 1.2+
  3. Disable SMBv1, patch for MS17-010
  4. Update all outdated software
  5. Implement network segmentation

- **Slide 6:** Closing — "Assess, Analyze, Report, Remediate"

### Script (Spoken Dialogue)
"Based on our findings, here are the top five remediation actions:

**One:** Disable Telnet immediately and migrate all remote administration to SSHv2 with key-based authentication. This eliminates credential interception.

**Two:** Enforce HTTPS across all web interfaces with TLS 1.2 or 1.3, and implement HSTS headers. Redirect all HTTP traffic.

**Three:** Disable SMBv1 via Group Policy on every Windows host, and apply the MS17-010 patch. This closes the EternalBlue vulnerability.

**Four:** Establish a patch management program. Update OpenSSH, apply vendor patches, and use a vulnerability scanner like OpenVAS monthly.

**Five:** Implement network segmentation with VLANs and firewall rules between segments. This limits lateral movement if one segment is compromised.

A good security assessment doesn't just find problems — it provides a clear path to fix them. Assess your network, analyze the data, report the findings, and remediate the risks. If you follow this cycle regularly, you'll stay ahead of attackers.

Thanks for watching!"

### Visual Cue
- Fade to closing screen with contact/social information
- Show "Subscribe for more security content" (if applicable)

---

## Appendix: Production Notes

### Equipment Needed
- Computer with Nmap and Wireshark installed
- Screen recording software (OBS Studio recommended)
- Microphone (USB condenser or headset)
- Optional: Teleprompter app for script reading

### Timing Breakdown
| Section | Duration |
|---------|----------|
| Introduction | 1:30 |
| Nmap Host Discovery | 1:30 |
| Nmap Port & Service Scanning | 2:00 |
| Wireshark Traffic Capture & Analysis | 2:30 |
| Compiling the Report | 2:30 |
| Key Findings Walkthrough | 1:00 |
| Recommendations & Takeaways | 1:00 |
| **Total** | **12:00** |

### On-Screen Text Suggestions
- Display key Nmap flags and their meanings as lower-thirds
- Show CVSS scores next to findings
- Annotate Wireshark filters with plain-English explanations
- Use color-coded severity badges (red=critical, orange=high, yellow=medium, green=low)

### Post-Production Tips
- Speed up repetitive Nmap scanning sections (use time-lapse effect)
- Add zoom-in effects on important Wireshark packet details
- Use captions for accessibility
- Blur any real credentials or IPs if using a live network
