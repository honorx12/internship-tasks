# Task 7: Vulnerability Scanning with Nikto

## Overview

This task demonstrates the use of **Nikto**, an open-source web server vulnerability scanner. Nikto performs comprehensive tests against web servers for potentially dangerous files, outdated server software, misconfigurations, and common vulnerabilities. It is widely used by penetration testers and security auditors during reconnaissance and vulnerability assessment phases.

### Key Features of Nikto
- Scans for over 6,700 potentially dangerous files/programs
- Checks for outdated server software and version-specific vulnerabilities
- Identifies server configuration issues (missing headers, directory indexing, etc.)
- Detects insecure files and scripts (backups, configuration files, debug scripts)
- Supports SSL/TLS scanning, HTTP proxy, and multiple output formats

---

## Nikto Scan Results Interpretation

The scan against `testphp.vulnweb.com` (IP: 44.228.249.3) identified **52 items** across **8,342 requests**. Below is a breakdown of the findings by category.

### 1. Missing Security Headers
**Findings:**
- Missing `X-Frame-Options` header (anti-clickjacking)
- Missing `X-Content-Type-Options` header (MIME-sniffing protection)
- Cookies (`PHPSESSID`, `admin`, `user`) created without `httponly` and `secure` flags

**Severity:** Medium  
**Impact:** These misconfigurations enable clickjacking attacks, MIME-type confusion attacks, and cookie theft via XSS (since JavaScript can access cookies without `httponly`). Missing `secure` flag means cookies are transmitted over unencrypted HTTP, exposing session tokens to network sniffing.  
**Remediation:**
- Add `X-Frame-Options: DENY` or `SAMEORIGIN` to server configuration.
- Add `X-Content-Type-Options: nosniff`.
- Set cookie flags via PHP: `session_set_cookie_params(['httponly' => true, 'secure' => true])` or via web server configuration.

### 2. Information Disclosure
**Findings:**
- `/info.php` and `/phpinfo.php` — PHP configuration disclosure
- `/.git/config` and `/.git/HEAD` — Git repository exposed
- `/CVS/Entries` — CVS metadata exposed
- `/robots.txt` — reveals restricted paths
- `/database/database.sql` — SQL dump exposed
- `/backup/backup.zip` — backup archive exposed
- `/wp-config.php.bak` — WordPress backup config file exposed

**Severity:** High  
**Impact:** Sensitive information such as database credentials, source code structure, file paths, and application logic can be extracted, enabling further targeted attacks. Exposed `.git` repositories allow an attacker to reconstruct the full source code history.  
**Remediation:**
- Remove or restrict access to `info.php`, `phpinfo.php`, and `phpmyadmin/`.
- Block `.git`, `.svn`, and `CVS` directories in the web server configuration.
- Never store backups, SQL dumps, or configuration files inside the web root.
- Restrict `robots.txt` only for legitimate crawler guidance; do not rely on it for security.

### 3. Directory Indexing
**Findings:**
- `/admin/`, `/api/`, `/cgi-bin/`, `/temp/`, `/includes/`, `/database/`, `/backup/`

**Severity:** Medium  
**Impact:** Directory listing allows attackers to browse the file system, discover additional endpoints, and download unprotected files. Combined with other findings, this greatly expands the attack surface.  
**Remediation:**
- Disable directory indexing in the web server: `autoindex off;` (nginx) or `Options -Indexes` (Apache).

### 4. SQL Injection (SQLi)
**Findings:**
- `/artists.php?artist=1` — "artist" parameter appears injectable
- `/category.php?cat=1` — "cat" parameter appears injectable

**Severity:** Critical  
**Impact:** Successful SQL injection can lead to data exfiltration (user credentials, personal data), authentication bypass, and in some cases remote code execution. This is one of the most dangerous web application vulnerabilities.  
**Remediation:**
- Use prepared statements / parameterized queries (PDO or MySQLi) instead of concatenating user input.
- Apply strict input validation and output encoding.
- Use a Web Application Firewall (WAF) as a defense-in-depth layer.

### 5. Cross-Site Scripting (XSS)
**Findings:**
- `/search.php?searchFor=test` — reflected XSS vector in "searchFor" parameter
- `/comments.php` — user input reflected without sanitization

**Severity:** High  
**Impact:** XSS allows an attacker to inject malicious scripts into web pages viewed by other users, leading to session hijacking, credential theft, defacement, or redirection to malicious sites.  
**Remediation:**
- Validate and sanitize all user input.
- Use output encoding (HTML entity encoding) for all user-controlled data.
- Implement Content Security Policy (CSP) headers.

### 6. Local File Inclusion (LFI)
**Findings:**
- `/display.php?display=1` — "display" parameter accepts file paths

**Severity:** High  
**Impact:** LFI can allow an attacker to read arbitrary files on the server (e.g., `/etc/passwd`, application source code) and, when combined with file upload, can lead to remote code execution.  
**Remediation:**
- Avoid including files based on user input.
- If required, use a whitelist of allowed file names.
- Disable `allow_url_include` and `allow_url_fopen` in `php.ini`.

### 7. Administrative Interface Exposure
**Findings:**
- `/admin/index.php` — admin login page
- `/wp-admin/` and `/wp-login.php` — WordPress admin interfaces
- `/phpmyadmin/` — database administration interface
- `/setup.php` — setup script still present

**Severity:** High  
**Impact:** Exposed administrative interfaces are prime targets for brute-force attacks, credential stuffing, and vulnerability exploitation. Setup scripts left in production can allow an attacker to reconfigure the application.  
**Remediation:**
- Restrict admin interfaces by IP whitelisting or VPN access.
- Remove setup scripts after deployment.
- Enforce strong password policies and implement account lockout.
- Use multi-factor authentication (MFA) where possible.

### 8. Other Findings
| Finding | Severity | Remediation |
|---|---|---|
| `/xmlrpc.php` — XML-RPC interface | Medium | Disable XML-RPC if not needed; block with WAF |
| `/crossdomain.xml` — insecure policy | Low | Restrict to trusted domains only |
| `Content-Encoding: deflate` misconfiguration | Low | Ensure proper encoding configuration |
| `/cgi-bin/test.cgi` — CGI test script | Medium | Remove test scripts in production |

---

## Usage

### Installation

**Linux (Debian/Ubuntu):**
```bash
sudo apt update
sudo apt install nikto -y
```

**macOS (Homebrew):**
```bash
brew install nikto
```

**Windows:**
1. Download Nikto from: https://github.com/sullo/nikto
2. Perl is required — install Strawberry Perl or ActivePerl
3. Run: `perl nikto.pl`

**From Source (any platform):**
```bash
git clone https://github.com/sullo/nikto.git
cd nikto/program
perl nikto.pl
```

### Basic Scan

```bash
# Scan a single target
nikto -h http://testphp.vulnweb.com

# Scan with SSL/TLS
nikto -h https://example.com -ssl

# Scan on a specific port
nikto -h 192.168.1.100 -p 8080

# Output results to a file
nikto -h http://testphp.vulnweb.com -o scan_results.txt

# Multiple output formats (HTML, CSV, XML)
nikto -h http://testphp.vulnweb.com -o scan.html -F html
nikto -h http://testphp.vulnweb.com -o scan.csv -F csv

# Tune scan to specific test types (e.g., information disclosure only)
nikto -h http://testphp.vulnweb.com -Tuning 2

# Use with proxy (e.g., Burp Suite)
nikto -h http://testphp.vulnweb.com -proxy http://127.0.0.1:8080

# Evade detection (various techniques)
nikto -h http://testphp.vulnweb.com -evasion 1

# Update Nikto database
nikto -update
```

### Tuning Options

Nikto allows selective test categories via the `-Tuning` parameter:

| Code | Category |
|------|----------|
| 1 | Interesting File / Seen in logs |
| 2 | Misconfiguration / Default File |
| 3 | Information Disclosure |
| 4 | Injection (XSS/SQL/HTML) |
| 5 | Remote File Retrieval |
| 6 | Denial of Service |
| 7 | Remote Command Execution |
| 8 | Remote / Local File Inclusion |
| 9 | Web Service / CMS specific |
| 0 | File Upload |

### Output Formats

- **TXT** — Plain text format (default)
- **HTML** — Human-readable report
- **CSV** — Spreadsheet-compatible format
- **XML** — Machine-readable for tool integration

---

## Important Considerations

- **Legal Authorization**: Always obtain explicit written permission before scanning any system you do not own. Unauthorized scanning may violate computer fraud laws.
- **False Positives**: Nikto may generate false positives. Always manually verify findings before acting on them.
- **Network Impact**: Nikto sends a large number of requests (8,000+ in this scan). Use caution in production environments or consider rate limiting.
- **Complementary Tools**: Nikto is best used alongside other tools like OWASP ZAP, Burp Suite, and Nmap for thorough assessments.

---

## References

- Nikto GitHub: https://github.com/sullo/nikto
- OWASP Testing Guide: https://owasp.org/www-project-web-security-testing-guide/
- testphp.vulnweb.com: https://testphp.vulnweb.com (deliberately vulnerable test site by Acunetix)
- Mozilla Security Headers: https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers
