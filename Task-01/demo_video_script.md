# Demo Video Script: How to Perform a Basic Network Scan with Nmap

**Duration:** 3–5 minutes  
**Target Audience:** Beginner cybersecurity students / SOC analysts  
**Tools Used:** Nmap 7.95 on Windows/Linux, target = DEV (192.168.43.108)

---

## Section 1 – Introduction (0:00 – 0:45)

**Visual:** Screen showing terminal / PowerShell.

**Narrator:**
"Hello and welcome. In this short demo, I'll show you how to run a basic Nmap scan against a live host on your local network, interpret the results, and understand what the 'filtered' port state means.

For this demonstration, our target is a Windows machine with IP address 192.168.43.108, hostname 'DEV'. Let's begin."

---

## Section 2 – Running the Scan (0:45 – 1:30)

**Visual:** Type and run `nmap -sV 192.168.43.108`.

**Narrator:**
"We start with a simple command: `nmap -sV 192.168.43.108`. The `-sV` flag tells Nmap to probe open or filtered ports for service and version information. Nmap first sends a ping to see if the host is alive. If the host responds, it proceeds to scan the most common 1,000 TCP ports.

Once the scan completes, we see the host is up and three ports are listed: 135, 139, and 445. Crucially, all three show a state of 'filtered'. Let's break down what that means."

---

## Section 3 – The -Pn Flag Explained (1:30 – 2:30)

**Visual:** Split screen — command with and without `-Pn`.

**Narrator:**
"Now, you may ask: what if the target doesn't respond to pings? Many firewalls block ICMP echo requests. In that case, Nmap would report the host as 'down' and stop. To bypass this, we use the `-Pn` flag.

`-Pn` tells Nmap: 'Skip the host-discovery ping phase — treat the target as alive and go straight to the port scan.' This is critical when scanning across firewalls or devices that block ICMP.

In our scan today, Nmap didn't need `-Pn` because the Windows firewall responded to the initial ping probe. But in a real-world pentest, you'll almost always include `-Pn` to avoid false 'host down' results."

---

## Section 4 – Interpreting "Filtered" Results (2:30 – 3:45)

**Visual:** Table graphic showing port 135, 139, 445 with "Filtered" column highlighted.

**Narrator:**
"A 'filtered' state means Nmap sent a SYN packet to that port but received no response — no SYN-ACK, no RST, and no ICMP unreachable. This silence usually indicates a firewall is **dropping** the packets before they reach the target service.

In this Windows environment, Windows Defender Firewall is silently blocking inbound connections to:
- Port 135 — MSRPC (Remote Procedure Call)
- Port 139 — NetBIOS Session Service
- Port 445 — SMB (Server Message Block)

These three ports are classic Windows attack vectors. The fact that they are filtered — not open — is good news from a security standpoint. It means the firewall is doing its job."

---

## Section 5 – Conclusion (3:45 – 5:00)

**Visual:** Terminal with scan results + bullet-point summary overlay.

**Narrator:**
"To recap:
- We scanned 192.168.43.108 with `nmap -sV`.
- The host is a Windows machine with a properly configured firewall.
- Ports 135, 139, and 445 are filtered — no remote access is exposed.
- Use `-Pn` when you need to scan hosts that may block ICMP.

Understanding the 'filtered' state is essential for any security analyst — it tells you a firewall is present and actively protecting the host. It also tells an attacker that a Windows machine is here, so defense-in-depth remains critical.

Thank you for watching. In the next video, we'll look at how to bypass simple filtering with alternative scan types."
