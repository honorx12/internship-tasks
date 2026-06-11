# Demo Video Script: Configuring a Basic Firewall Using UFW on Ubuntu

**Title:** Configuring a Basic Firewall Using UFW on Ubuntu  
**Duration:** 3–5 minutes  
**Target audience:** Beginners to intermediate Linux users / system administrators

---

## Scene 1 – Introduction (0:00 – 0:45)

| Visual Cue | Dialogue |
|---|---|
| Screen shows presenter webcam (small) and a clean Ubuntu desktop. The terminal is open and ready. | "Hi everyone. In this short demo, I'm going to show you how to set up a basic firewall on Ubuntu using UFW – the Uncomplicated Firewall. UFW is a simple, command-line wrapper around iptables that makes it easy to secure your server without needing to learn complex packet-filter syntax." |
| Text overlay appears: **Why UFW?** with bullet points: *Simple syntax*, *Built into Ubuntu*, *Persistence across reboots* | "UFW comes pre-installed on most Ubuntu systems, its rules persist across reboots, and the syntax is straightforward – perfect for beginners and production use alike." |

---

## Scene 2 – Checking & Installing UFW (0:45 – 1:30)

| Visual Cue | Dialogue |
|---|---|
| Presenter types: `sudo ufw status verbose`<br><br>Output shows: `Status: inactive` | "Before we begin, let's check whether UFW is already installed and enabled. I'll run `sudo ufw status verbose`. As you can see, it says 'Status: inactive'. That means UFW is present but not yet protecting this machine." |
| Presenter types: `sudo apt update && sudo apt install ufw -y` | "If UFW weren't installed, you'd install it with `sudo apt update && sudo apt install ufw -y`." |

---

## Scene 3 – Allowing SSH (1:30 – 2:15)

| Visual Cue | Dialogue |
|---|---|
| Presenter types: `sudo ufw allow ssh`<br><br>Output: `Rule added`<br>`Rule added (v6)` | "The very first rule we should add is one to allow SSH traffic on port 22. This is critical – if you're configuring a remote server, you must add this rule before enabling the firewall, or you'll lose your connection and lock yourself out." |
| Text overlay: **Always allow SSH first!** in a warning box. | "The command is simple: `sudo ufw allow ssh`. UFW automatically creates rules for both IPv4 and IPv6, as you can see from the output." |

---

## Scene 4 – Denying HTTP (2:15 – 2:55)

| Visual Cue | Dialogue |
|---|---|
| Presenter types: `sudo ufw deny http`<br><br>Output: `Rule added`<br>`Rule added (v6)` | "Next, let's deny HTTP traffic on port 80. If this server isn't running a public website, there's no reason to leave port 80 open. Blocking it reduces our attack surface." |
| Text overlay: **`ufw deny http`** and a small graphic showing a blocked HTTP connection. | "We run `sudo ufw deny http`. Notice the keyword 'deny' instead of 'allow'. UFW will silently drop packets that hit this port, rather than sending a reject response – a small but useful security measure." |

---

## Scene 5 – Enabling UFW (2:55 – 3:30)

| Visual Cue | Dialogue |
|---|---|
| Presenter types: `sudo ufw --force enable`<br><br>Output: `Firewall is active and enabled on system startup` | "Now we're ready to turn the firewall on. I'll run `sudo ufw --force enable`. The `--force` flag prevents UFW from asking for a confirmation prompt, which is useful for scripting." |
| A brief animation shows a shield appearing over the server icon. | "The firewall is now active and will start automatically on every boot." |

---

## Scene 6 – Verifying the Rules (3:30 – 4:15)

| Visual Cue | Dialogue |
|---|---|
| Presenter types: `sudo ufw status verbose`<br><br>Full output is shown on screen, with the SSH and HTTP rules highlighted (e.g., SSH row in green, HTTP row in red). | "Let's verify our configuration with `sudo ufw status verbose`. The output confirms the firewall is active, the default policy denies incoming traffic, and our two rules are in place: SSH is allowed and HTTP is denied. The v6 rows indicate that both IPv4 and IPv6 are covered." |
| Presenter also types: `sudo ufw status numbered` | "For a numbered view – which is handy when you want to delete a specific rule – you can use `sudo ufw status numbered`." |

---

## Scene 7 – Conclusion & Best Practices (4:15 – 5:00)

| Visual Cue | Dialogue |
|---|---|
| Presenter faces camera. A summary text card appears: **What we covered:** *Install/check UFW*, *Allow SSH*, *Deny HTTP*, *Enable & verify* | "That's it! In under five minutes we've configured a basic firewall. Let's recap what we did: we checked that UFW was installed, added an SSH allow rule, added an HTTP deny rule, enabled the firewall, and verified everything." |
| A second text card appears: **Keep in mind:** *Restrict SSH to specific IPs*, *Use `ufw deny` for unused ports*, *Enable logging for troubleshooting* | "A few best practices to keep in mind: in production, restrict SSH access to a specific trusted IP address. Deny any other ports you're not actively using. And consider turning on logging with `ufw logging on` to help with troubleshooting." |
| Presenter smiles, fades to "Thanks for watching" slide. | "Thanks for watching. Stay secure!" |
