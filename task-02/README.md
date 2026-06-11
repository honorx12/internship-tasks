# Basic Firewall Configuration with UFW

## What is UFW?

**UFW** (Uncomplicated Firewall) is a user-friendly front-end for managing `iptables` on Linux systems, primarily used on Ubuntu and Debian-based distributions. It provides a simplified command-line interface for configuring packet filtering rules without needing to understand the complexity of raw `iptables` syntax.

UFW is designed to be intuitive – common operations like allowing or denying traffic on specific ports can be expressed as simple one-line commands.

---

## Installing UFW

On Ubuntu, UFW is often included by default but may not be active. If it is not installed:

```bash
sudo apt update
sudo apt install ufw
```

The accompanying script (`ufw_configuration.sh`) performs this step automatically.

---

## Steps Performed by `ufw_configuration.sh`

### 1. Install UFW (if missing)
The script checks whether `ufw` is available on the `PATH`. If not, it runs `apt-get install ufw`.

### 2. Allow SSH (port 22/tcp)
```bash
ufw allow ssh
```
This creates a rule that permits inbound TCP connections on port 22. **This is always done first** when configuring a remote server so that the SSH session is not interrupted when the firewall is enabled.

### 3. Deny HTTP (port 80/tcp)
```bash
ufw deny http
```
This creates a rule that drops inbound TCP connections on port 80. In a scenario where the server is not meant to serve web content, denying HTTP reduces the attack surface by blocking unencrypted web traffic.

### 4. Enable UFW
```bash
ufw --force enable
```
Activates the firewall and all defined rules. The `--force` flag suppresses the confirmation prompt, which is required for non-interactive execution.

### 5. Display status
```bash
ufw status verbose
```
Shows the current set of rules, the default policy, and logging settings – providing immediate visual confirmation that the configuration is correct.

---

## Verifying the Firewall Rules

After the script completes, you can manually verify the rules at any time with:

```bash
sudo ufw status verbose
```

Example output:

```
Status: active
Logging: on (low)
Default: deny (incoming), allow (outgoing), disabled (routed)
New profiles: skip

To                         Action      From
--                         ------      ----
22/tcp (SSH)               ALLOW IN    Anywhere
80/tcp (HTTP)              DENY IN     Anywhere
22/tcp (SSH (v6))          ALLOW IN    Anywhere (v6)
80/tcp (HTTP (v6))         DENY IN     Anywhere (v6)
```

To see a numbered list (useful for deleting rules later):

```bash
sudo ufw status numbered
```

---

## Security Implications

| Rule          | Effect                                                                            |
|---------------|-----------------------------------------------------------------------------------|
| **Allow SSH**  | Enables remote administration. Keep this restricted to trusted IPs in production. |
| **Deny HTTP**  | Blocks unencrypted web traffic. Useful if the server does not host a website.     |
| **Default deny incoming** | Any service not explicitly allowed is blocked by default, following the principle of least privilege. |

### Important Considerations

- **Order matters.** `ufw allow ssh` must be configured **before** enabling the firewall when working over a remote SSH connection. Failure to do so will lock you out.
- **IPv6.** UFW automatically mirrors rules for IPv6 (as shown in the status output), ensuring dual-stack protection.
- **Persistence.** UFW rules survive reboots by default once enabled.
- **Production hardening.** In production environments, consider restricting SSH to specific source IPs (`ufw allow from 192.168.1.100 to any port 22`) and logging denied packets with `ufw logging on`.

---

## Cleaning Up

To reset the firewall to its default state:

```bash
sudo ufw reset
```

To disable the firewall:

```bash
sudo ufw disable
```

---

## References

- [UFW – Community Help Wiki](https://help.ubuntu.com/community/UFW)
- `man ufw`
