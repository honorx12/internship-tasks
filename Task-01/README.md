# Task-01: Nmap Basic Network Scan

## Target

- IP: 192.168.169.37 (Default Gateway/Router)

- Network: 192.168.169.0/24

## Commands Used

### Host Discovery

nmap -sn 192.168.169.0/24

### TCP Scan

nmap -Pn -sV -sC -O 192.168.169.37 -oN nmap_scan_results.txt

### UDP Scan

nmap -Pn -sU --top-ports 20 192.168.169.37 -oN nmap_udp_results.txt

## Results

### TCP Ports

| Port | State | Service | Version |

|------|-------|---------|---------|

| 53/tcp | open | DNS | dnsmasq 2.51 |

### UDP Ports

| Port | State | Service |

|------|-------|---------|

| 53/udp | open | DNS |

| 67/udp | open|filtered | DHCP Server |

## Findings & Analysis

- Router exposes minimal attack surface

- DNS service running dnsmasq 2.51 (older version)

- DHCP server active on UDP 67

- OS fingerprinting inconclusive — Linux-based behavior detected

## Files

- nmap_scan_results.txt — TCP scan output

- nmap_udp_results.txt — UDP scan output
