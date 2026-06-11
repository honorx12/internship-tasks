# Research Report on Common Network Security Threats

## 1. Introduction

Network security threats encompass a wide range of malicious activities designed to compromise the confidentiality, integrity, and availability of networked systems. As organizations increasingly rely on interconnected digital infrastructure, understanding these threats becomes critical for effective defense. This report examines three prevalent network security threats: Denial of Service (DoS) attacks, Man-in-the-Middle (MITM) attacks, and Spoofing attacks. For each threat, we analyze its mechanism, real-world impact, and mitigation strategies.

## 2. Denial of Service (DoS) Attacks

### 2.1 How It Works

A Denial of Service (DoS) attack aims to make a machine, network resource, or service unavailable to its intended users by overwhelming it with a flood of illegitimate requests or traffic. In a Distributed Denial of Service (DDoS) variant, the attack originates from multiple compromised systems (a botnet), amplifying the scale and making mitigation more difficult.

Common DoS techniques include:

- **Volumetric attacks**: Saturate network bandwidth with massive traffic (e.g., UDP floods, ICMP floods).
- **Protocol attacks**: Exploit weaknesses in network protocols (e.g., SYN flood, Ping of Death, Smurf attack).
- **Application-layer attacks**: Target specific application features or endpoints (e.g., HTTP GET/POST floods, Slowloris).

### 2.2 Impact

DoS attacks can cause:

- **Service unavailability**: Legitimate users cannot access websites, applications, or APIs.
- **Revenue loss**: E-commerce platforms lose sales during downtime; subscription services face churn.
- **Operational disruption**: Internal systems, email, and communication tools become inaccessible.
- **Reputational damage**: Customers lose trust in organizations that cannot maintain reliable service.
- **Financial costs**: Incident response, forensic investigation, and infrastructure scaling incur significant expenses.

### 2.3 Real-World Examples

| Attack | Year | Details |
|---|---|---|
| **GitHub DDoS (2018)** | 2018 | A 1.35 Tbps DDoS attack targeting GitHub's infrastructure. Mitigated within 10 minutes via automated DDoS protection systems. |
| **Dyn DNS DDoS (2016)** | 2016 | Botnet of IoT devices (Mirai malware) launched a massive DDoS against Dyn, disrupting Twitter, Netflix, Reddit, and other major sites on the US East Coast. |
| **AWS Shield Response (2020)** | 2020 | AWS mitigated a 2.3 Tbps DDoS attack, the largest recorded at the time, using its Shield infrastructure. |

### 2.4 Mitigation Strategies

| Strategy | Description |
|---|---|
| **Rate limiting** | Restrict the number of requests from a single IP address within a given time window. |
| **Traffic filtering** | Deploy firewalls and intrusion prevention systems to drop malicious traffic based on signatures and anomalies. |
| **Anycast networks** | Distribute traffic across multiple data centers to absorb volumetric attacks. |
| **DDoS protection services** | Use cloud-based mitigation (e.g., Cloudflare, AWS Shield, Akamai) that scrubs malicious traffic before it reaches the origin. |
| **Monitoring and alerting** | Implement real-time traffic analysis to detect anomalous patterns early. |
| **Over-provisioning** | Build capacity beyond expected peak demand to absorb smaller-scale attacks. |
| **Web Application Firewall (WAF)** | Block application-layer attacks by inspecting HTTP request patterns. |

## 3. Man-in-the-Middle (MITM) Attacks

### 3.1 How It Works

A Man-in-the-Middle (MITM) attack occurs when an attacker secretly intercepts and potentially alters the communication between two parties who believe they are directly communicating with each other. The attacker positions themselves in the data flow, either by eavesdropping (passive) or by modifying messages (active).

Common MITM techniques include:

- **ARP spoofing / poisoning**: The attacker sends forged ARP messages to associate their MAC address with the IP address of a legitimate device, rerouting traffic through their system.
- **DNS spoofing / cache poisoning**: The attacker corrupts a DNS resolver's cache to redirect users to malicious websites.
- **SSL stripping**: The attacker downgrades an HTTPS connection to HTTP, allowing interception of plaintext data.
- **Rogue access points**: The attacker sets up a fake Wi-Fi access point with a legitimate-sounding SSID to capture all traffic from connected devices.
- **Session hijacking**: The attacker steals a valid session token (e.g., via packet sniffing or cross-site scripting) to impersonate an authenticated user.

### 3.2 Impact

MITM attacks can lead to:

- **Data breaches**: Sensitive information such as credentials, personal data, financial details, and intellectual property is exposed.
- **Credential theft**: Login credentials intercepted in transit enable account takeover.
- **Session hijacking**: Attackers take over authenticated sessions to perform unauthorized actions.
- **Data tampering**: Critical messages or transactions can be modified (e.g., altering bank transfer details).
- **Legal and regulatory penalties**: Failure to protect data in transit can result in non-compliance with regulations such as GDPR, HIPAA, or PCI DSS.

### 3.3 Real-World Examples

| Attack | Year | Details |
|---|---|---|
| **Superfish adware (2015)** | 2015 | Lenovo pre-installed Superfish software on laptops, which performed MITM attacks on HTTPS connections by injecting ads, weakening SSL/TLS security. |
| **Comcast MITM injection (2018)** | 2018 | Comcast was found injecting JavaScript into HTTP web pages to display its own ads and warnings, effectively acting as a MITM. |
| **Rogue LTE base stations (Stingrays)** | Ongoing | Law enforcement and malicious actors use IMSI catchers (Stingrays) to impersonate cell towers and intercept mobile communications. |

### 3.4 Mitigation Strategies

| Strategy | Description |
|---|---|
| **End-to-end encryption (TLS/SSL)** | Encrypt all communications in transit using strong cipher suites and TLS 1.2 or higher. |
| **Certificate Pinning / HSTS** | HTTP Strict Transport Security forces browsers to use HTTPS; certificate pinning prevents acceptance of rogue certificates. |
| **DNSSEC** | DNS Security Extensions authenticate DNS responses, preventing DNS spoofing and cache poisoning. |
| **Mutual Authentication** | Require both client and server to prove their identity (e.g., mutual TLS). |
| **VPN usage** | Use encrypted VPN tunnels, especially on untrusted networks (public Wi-Fi). |
| **ARP spoofing detection** | Monitor ARP tables for inconsistencies and deploy dynamic ARP inspection on network switches. |
| **Network segmentation** | Isolate sensitive systems into separate VLANs to limit an attacker's lateral movement. |
| **Employee awareness training** | Educate users to verify HTTPS certificates and avoid untrusted networks. |

## 4. Spoofing

### 4.1 How It Works

Spoofing is a technique where an attacker masquerades as a trusted entity by falsifying data to gain an illegitimate advantage. Spoofing can occur at multiple layers of the network stack.

Common types of spoofing:

- **IP spoofing**: The attacker crafts IP packets with a forged source IP address to impersonate a trusted system, often used in DoS amplification attacks and to bypass access controls.
- **Email spoofing**: Attackers forge the `From` header in emails to make messages appear to come from a legitimate source, commonly used in phishing and business email compromise (BEC).
- **ARP spoofing**: As described in MITM attacks, forged ARP messages link the attacker's MAC address to a legitimate IP address.
- **DNS spoofing**: Attackers corrupt DNS records to redirect users to fraudulent websites.
- **Caller ID spoofing**: Attackers falsify the phone number displayed on caller ID to impersonate trusted organizations.

### 4.2 Impact

Spoofing attacks can result in:

- **Phishing and social engineering success**: Spoofed emails and caller IDs trick victims into revealing credentials or transferring funds.
- **Unauthorized access**: IP spoofing can bypass network access control lists (ACLs) and firewall rules.
- **Amplification attacks**: Spoofed source IPs in DNS and NTP amplification attacks direct massive traffic volumes at victims.
- **Reputational harm**: Customers lose trust when attackers impersonate an organization's email domain or phone numbers.
- **Financial fraud**: Business email compromise (BEC) attacks that use email spoofing cost organizations billions annually.

### 4.3 Real-World Examples

| Attack | Year | Details |
|---|---|---|
| **Sony Pictures attack (2014)** | 2014 | Attackers used IP spoofing to conceal their origin during the breach of Sony Pictures, complicating attribution. |
| **BEC attack on Google and Facebook (2019)** | 2013-2019 | A Lithuanian man spoofed emails to impersonate a hardware supplier, tricking Google and Facebook into wiring over $120 million in fraudulent payments. |
| **GitHub DDoS via IP Spoofing (2018)** | 2018 | The Memcached amplification attack that hit GitHub used IP-spoofed UDP packets to magnify traffic 50,000x. |
| **DNS Spoofing on MyEtherWallet (2018)** | 2018 | Attackers poisoned DNS servers to redirect MyEtherWallet users to a phishing site that stole cryptocurrency funds. |

### 4.4 Mitigation Strategies

| Strategy | Description |
|---|---|
| **Packet filtering (ingress/egress filtering)** | Block packets with source IP addresses that do not originate from the expected network (BCP 38 / RFC 2827). |
| **SPF, DKIM, and DMARC** | Email authentication protocols verify that emails originate from authorized servers and have not been tampered with. |
| **DNSSEC** | Authenticates DNS responses to prevent DNS spoofing and cache poisoning. |
| **Port security and DHCP snooping** | Prevent unauthorized devices from connecting to the network and forging MAC or IP addresses. |
| **Network Access Control (NAC)** | Enforce endpoint compliance before granting network access. |
| **Certificate validation** | Require proper certificate chain validation, OCSP stapling, and certificate revocation checking. |
| **Multi-Factor Authentication (MFA)** | Reduces the impact of credential theft resulting from spoofing-based phishing. |

## 5. Comparative Summary

| Aspect | DoS/DDoS | MITM | Spoofing |
|---|---|---|---|
| **Primary goal** | Service disruption | Data interception / manipulation | Identity concealment / impersonation |
| **Attack vector** | Traffic floods | Network layer interception | Falsified headers / identifiers |
| **Confidentiality impact** | Low (targets availability) | High (data exposed) | Medium (enables further attacks) |
| **Availability impact** | High | Low | Low |
| **Ease of attribution** | Moderate | Difficult | Very difficult |

## 6. General Recommendations

Organizations should adopt a layered security approach (defense in depth) to address these threats holistically:

1. **Encrypt everything in transit**: Use TLS 1.3 for all network communications; enforce HSTS on web applications.
2. **Authenticate and validate**: Deploy email authentication (SPF/DKIM/DMARC), DNSSEC, and certificate validation.
3. **Monitor continuously**: Implement network monitoring, intrusion detection/prevention systems (IDS/IPS), and log analysis to detect anomalies.
4. **Segment the network**: Use VLANs and firewalls to isolate critical assets and limit lateral movement.
5. **Prepare for DDoS**: Engage DDoS protection services and develop an incident response plan specific to volumetric attacks.
6. **Train employees**: Conduct regular security awareness training covering phishing, email spoofing, and safe Wi-Fi practices.
7. **Keep systems patched**: Apply security patches promptly to close vulnerabilities that enable these attacks.
8. **Adopt Zero-Trust principles**: Never trust, always verify — authenticate every request regardless of origin.

## 7. Conclusion

Denial of Service attacks, Man-in-the-Middle attacks, and Spoofing represent persistent and evolving threats to network security. While each attack type targets different aspects of the CIA triad (Confidentiality, Integrity, Availability), they often work in combination. For example, IP spoofing is commonly used in DDoS amplification attacks, and ARP spoofing enables MITM interception.

Effective defense requires a proactive, multi-layered strategy combining technological controls (encryption, authentication, filtering), continuous monitoring, and organizational measures (training, incident response planning). As attack techniques evolve, organizations must regularly assess their security posture and adapt their defenses accordingly. Understanding these common threats is the first step toward building resilient, secure networks that can withstand the modern threat landscape.

---

*Report compiled for Task 4 — Research Report on Common Network Security Threats*
