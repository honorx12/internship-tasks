# Task 4: Research Report on Common Network Security Threats

## Overview

This deliverable is a comprehensive research report examining three of the most prevalent network security threats: Denial of Service (DoS) attacks, Man-in-the-Middle (MITM) attacks, and Spoofing attacks.

## Report Contents

The report (`network_security_threats_report.md`) covers:

- **Introduction** — Context and scope of the research
- **Denial of Service (DoS/DDoS)** — Mechanisms (volumetric, protocol, application-layer), notable examples (GitHub 2018, Dyn 2016), and mitigation techniques (rate limiting, anycast, DDoS protection services)
- **Man-in-the-Middle (MITM)** — Techniques (ARP spoofing, SSL stripping, rogue access points), real-world incidents (Superfish, Comcast injection), and defenses (TLS, HSTS, DNSSEC, VPNs)
- **Spoofing** — Types (IP, email, DNS, ARP, caller ID), high-profile cases (Google/Facebook BEC, MyEtherWallet DNS hijack), and mitigations (SPF/DKIM/DMARC, ingress filtering, MFA)
- **Comparative Summary** — Side-by-side comparison of goals, vectors, and impacts
- **General Recommendations** — Eight actionable security best practices
- **Conclusion** — Key takeaways for building resilient network defenses

## Key Findings

- DoS attacks primarily target **availability**; MITM attacks target **confidentiality**; spoofing enables **impersonation** and amplifies other attacks.
- Many real-world breaches combine multiple techniques (e.g., IP spoofing used in DDoS amplification).
- Effective defense requires a **layered, defense-in-depth approach** combining encryption, authentication, monitoring, segmentation, and employee training.

## File Structure

```
Task-04/
├── README.md                                # This file
└── network_security_threats_report.md       # Full research report
```
