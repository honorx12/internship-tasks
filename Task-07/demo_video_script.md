# Demo Video Script: Vulnerability Scanning with Nikto

**Title:** Vulnerability Scanning with Nikto  
**Duration:** 4–6 minutes  
**Target Audience:** Security enthusiasts, penetration testers, web developers, DevOps engineers  
**Prerequisites:** Basic understanding of web servers and HTTP

---

## Scene 1: Introduction (0:00 – 0:45)

**Visual:**  
- Full-screen title card: **"Vulnerability Scanning with Nikto"**  
  - Subtitle: "Automated Web Server Security Assessment"  
  - Background: screenshot of a terminal with Nikto output blurred in the background  
- Cut to presenter (talking head) or voice-over with screen recording

**Audio (Voice-over / Presenter):**

> "Welcome. In this demo, we'll explore Nikto — one of the most widely used open-source web server vulnerability scanners. Nikto performs comprehensive tests against web servers, checking for over 6,700 potentially dangerous files, outdated software versions, misconfigurations, and common vulnerabilities like SQL injection and cross-site scripting. It's a go-to tool for penetration testers during the reconnaissance phase. By the end of this video, you'll know how to install Nikto, run a scan, interpret the results, and take action on what you find."

---

## Scene 2: Installation (0:45 – 1:30)

**Visual:**  
- Screen recording of a terminal session

**Audio:**

> "Nikto is written in Perl and runs on Linux, macOS, and Windows. Let's install it on Ubuntu."

**Actions on screen:**

```bash
sudo apt update
sudo apt install nikto -y
```

- Package manager output scrolls, showing download and installation progress

**Audio:**

> "On macOS with Homebrew, you'd run `brew install nikto`. On Windows, download Nikto from GitHub and run it with Perl via `perl nikto.pl`. Once installed, let's verify it's working."

```bash
nikto -version
```

- Output: `Nikto v2.5.0`

**Audio:**

> "You can also update Nikto's vulnerability database to ensure you're testing against the latest threats:"

```bash
nikto -update
```

> "With that done, we're ready to scan."

---

## Scene 3: Running a Basic Scan (1:30 – 2:45)

**Visual:**  
- Terminal screen recording, split into two parts: command entry and output

**Audio:**

> "We'll scan `testphp.vulnweb.com`, a deliberately vulnerable test site provided by Acunetix. This is a legal target for security testing. Never scan a system without explicit authorization."

**Actions on screen:**

```bash
nikto -h http://testphp.vulnweb.com
```

**Audio:**

> "Here's the basic command. We pass the target host with `-h`. As the scan starts, Nikto displays the target IP address, hostname, port, and the web server software — nginx 1.19.0 in this case."

- Screen shows the Nikto banner populating with target info

**Audio:**

> "Now watch as findings start rolling in. Each line prefixed with a `+` symbol represents a detected issue. Nikto is checking for missing security headers, exposed configuration files, directory listings, and potential injection points."

- Screen shows findings appearing line by line

```text
+ /: X-Frame-Options header is not present.
+ /config.php: PHP Config file found.
+ /.git/config: Git config file found.
+ /admin/: Directory indexing found.
```

**Audio:**

> "Already in the first few seconds, Nikto has found missing clickjacking protections, a PHP configuration file, an exposed Git repository, and directory listing — all of which are security concerns."

**Visual:**  
- Time-lapse or fast-forward effect showing more findings scrolling

---

## Scene 4: Interpreting the Results (2:45 – 4:15)

**Visual:**  
- Terminal output from the completed scan, scrolled to show the summary

**Audio:**

> "The scan completed with 52 findings from over 8,300 requests. Let's break down the most critical results."

**Visual:**  
- Screen zooms in on specific findings, with annotation overlays (red boxes/highlights)

**Audio (with corresponding visual highlights):**

> **Critical — SQL Injection:**  
> *Finding:* `/artists.php?artist=1` — The artist parameter appears injectable.  
> *Impact:* An attacker could extract the entire database, including user credentials and personal data.  
> *Fix:* Use parameterized queries — never concatenate user input directly into SQL statements."

> **High — Information Disclosure:**  
> *Finding:* `.git/config` exposed, `phpinfo.php` accessible, `database.sql` dump available for download.  
> *Impact:* Source code, database credentials, and application architecture are leaked.  
> *Fix:* Block access to `.git` directories in your web server config; remove `info.php` and backup files from production."

> **High — Cross-Site Scripting:**  
> *Finding:* `/search.php?searchFor=test` — reflected XSS in the search parameter.  
> *Impact:* Attackers can inject scripts to steal cookies, redirect users, or deface pages.  
> *Fix:* Sanitize all user input and use output encoding."

> **Medium — Directory Indexing:**  
> *Finding:* `/admin/`, `/temp/`, `/includes/`, `/backup/` all have directory listing enabled.  
> *Impact:* Attackers can browse server directories and discover sensitive files.  
> *Fix:* Disable directory indexing: `Options -Indexes` in Apache or `autoindex off;` in nginx."

**Audio:**

> "Nikto also flagged cookie security issues, exposed admin panels, a WordPress XML-RPC endpoint, and a phpMyAdmin interface — all of which expand the attack surface."

---

## Scene 5: Remediation Discussion (4:15 – 5:15)

**Visual:**  
- Split screen: terminal on top, text editor with config file on bottom

**Audio:**

> "Let's walk through fixes for the most impactful findings. We'll start with the web server configuration."

**Actions on screen:**  
- Opening `/etc/nginx/sites-available/default` in a text editor

```nginx
add_header X-Frame-Options "SAMEORIGIN" always;
add_header X-Content-Type-Options "nosniff" always;
autoindex off;
location ~ /\.git { deny all; }
location ~* (config\.php|info\.php) { deny all; }
```

**Audio:**

> "Add the missing security headers, disable directory listing, and block access to sensitive paths."

**Actions on screen:**  
- Running nginx config test and reload

```bash
sudo nginx -t
sudo systemctl reload nginx
```

**Audio:**

> "Test the configuration and reload. For the SQL injection and XSS issues, the fixes are in the application code:"

**Visual:**  
- Code snippet of PHP prepared statement vs. vulnerable query

```php
// VULNERABLE — do NOT use
$query = "SELECT * FROM artists WHERE id = " . $_GET['artist'];

// SECURE — use prepared statements
$stmt = $pdo->prepare("SELECT * FROM artists WHERE id = ?");
$stmt->execute([$_GET['artist']]);
```

**Audio:**

> "Switch from string concatenation to prepared statements. For XSS, use `htmlspecialchars()` when outputting user data."

**Visual:**  
- Remove/restrict admin panels: bullet points appear on screen

```text
- Remove setup.php and phpmyadmin from production
- Restrict /admin/ and /wp-admin/ by IP whitelist
- Add HTTP Basic Auth to phpMyAdmin
- Enable HTTPS site-wide for secure cookies
```

---

## Scene 6: Conclusion & Best Practices (5:15 – 6:00)

**Visual:**  
- Summary slide with bullet points over a terminal-screenshot background

**Audio:**

> "To wrap up, here are key takeaways:"

**On-screen bullet points (animated entrance):**

1. **Nikto is fast and thorough** — 6,700+ checks in minutes
2. **Always get permission** — unauthorized scanning is illegal
3. **Verify findings manually** — Nikto can produce false positives
4. **Layer your defenses** — combine Nikto with OWASP ZAP, Burp Suite, and SAST tools
5. **Fix holistically** — address code, config, and infrastructure
6. **Scan regularly** — integrate into your CI/CD pipeline

**Audio:**

> "Nikto is an essential tool in any security tester's arsenal. It's fast, thorough, and free. Regular scanning helps catch misconfigurations before attackers do. Integrate it into your development pipeline for continuous security assessment."

**Visual:**  
- Fade to end card with links:
  - Nikto GitHub: https://github.com/sullo/nikto
  - OWASP Testing Guide: https://owasp.org/www-project-web-security-testing-guide/

**Audio:**

> "Links are in the description. Thanks for watching, and happy — and responsible — hacking."

**Visual:**  
- End screen with "Subscribe" button mockup and video suggestion overlay

---

## Production Notes

- **Screen resolution:** Record at 1920×1080 for best quality
- **Terminal font:** Monospace 14pt (e.g., Fira Code, JetBrains Mono) with a dark theme
- **Color scheme:** Green text on black background for terminal, or use the Solarized Dark theme
- **Audio:** Use a noise-cancelling microphone; maintain consistent volume
- **Pacing:** Allow 2–3 seconds after each command execution for the viewer to read output
- **Captions:** Include English subtitles for accessibility
- **Sensitive content:** When showing SQLi or XSS payloads, blur out any real credentials or session tokens
