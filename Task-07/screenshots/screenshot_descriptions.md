# Screenshot Descriptions for Nikto Vulnerability Scan

This document provides detailed textual descriptions of what each screenshot would show. These descriptions are intended as a guide for creating actual screenshots or for inclusion in documentation where images cannot be embedded.

---

## Screenshot 1: Nikto — Starting a Basic Scan

**Filename:** `nikto_scan_start.png`

**Description:**
A terminal window with a dark background (e.g., GNOME Terminal or Windows Terminal with a green-on-black color scheme). The command line shows:

```
$ nikto -h http://testphp.vulnweb.com
```

Below the command, the Nikto banner has started printing:

```
- Nikto v2.5.0
---------------------------------------------------------------------------
+ Target IP:          44.228.249.3
+ Target Hostname:    testphp.vulnweb.com
+ Target Port:        80
+ Start Time:         2026-06-01 09:15:22 (GMT-5)
---------------------------------------------------------------------------
- Server: nginx/1.19.0
- Root: /
---------------------------------------------------------------------------
```

The cursor is blinking on the next line, indicating the scan is in progress. No findings have been printed yet. The terminal tab title reads "nikto scan".

---

## Screenshot 2: Nikto — Scan in Progress with Findings

**Filename:** `nikto_scan_progress.png`

**Description:**
The same terminal window, now showing approximately 15-20 lines of scan output scrolling upward. Visible findings include:

```
+ /: The anti-clickjacking X-Frame-Options header is not present.
+ /: The X-Content-Type-Options header is not set.
+ /index.php: Cookie PHPSESSID created without the httponly flag.
+ /index.php: Cookie PHPSESSID created without the secure flag.
+ /config.php: PHP Config file found.
+ /.git/config: Git config file found.
+ /admin/: Directory indexing found.
+ /admin/index.php: Administrative login page found.
```

Each line is prefixed with a `+` symbol and is color-coded: informational items in white, medium-severity items in yellow, and high-severity items in red (if terminal supports color). The server IP and port are displayed at the top. A progress indicator or elapsed time may be shown at the bottom. The scrollbar thumb is small, indicating many more lines of output are buffered above.

---

## Screenshot 3: Nikto — Scan Completion Summary

**Filename:** `nikto_scan_complete.png`

**Description:**
The terminal window now shows the final output of the scan. The last lines display:

```
+ /phpmyadmin/: phpMyAdmin directory found.
+ 8342 requests: 0 error(s) and 52 item(s) reported on remote host
+ End Time:           2026-06-01 09:25:47 (GMT-5) (625 seconds)
---------------------------------------------------------------------------
+ 1 host(s) tested
```

The shell prompt has returned, e.g.:

```
$
```

The full scrollback buffer contains all 52 findings. The user has scrolled back up to see the complete list. The terminal window may be maximized or have a large buffer size to capture the full output.

---

## Screenshot 4: Nikto — HTML Report View

**Filename:** `nikto_html_report.png`

**Description:**
A web browser (e.g., Firefox or Chrome) displaying the Nikto HTML report generated with:

```
nikto -h http://testphp.vulnweb.com -o nikto_report.html -F html
```

The report is styled with a clean, readable layout:

- **Header section**: Displays "Nikto Report" with the Nikto version number.
- **Target summary**: A table showing Target IP (44.228.249.3), Hostname (testphp.vulnweb.com), Port (80), Server (nginx/1.19.0), and Scan Date.
- **Findings table**: Columns for "#", "Vulnerability", "OSVDB ID", "CVE ID", and "Details". Each row is alternately shaded for readability. Rows with Critical/High severity findings are highlighted in red or have a red left border.
- **Summary footer**: Total requests, errors, and items found.

The browser URL bar shows `file:///home/user/nikto_report.html`. The page is fully rendered with no broken images or missing styles.

---

## Screenshot 5: Burp Suite Proxy — Capturing Nikto Traffic

**Filename:** `nikto_burp_proxy.png`

**Description:**
A split-screen view of Burp Suite Community Edition (or Professional), with Nikto's traffic being proxied through it.

**Left side (Burp Proxy — HTTP History tab):**
A table with columns: #, Method (GET/POST), Host (testphp.vulnweb.com), Path (/artists.php?artist=1, /category.php?cat=1, etc.), Params, Status, Length, and MIME Type. Multiple rows are highlighted — some in red (indicating potential issues like SQL injection attempts) and others in yellow (indicating interesting server responses like 200 OK on a path that should 404).

**Right side (Request/Response viewer):**
The top pane shows a raw HTTP GET request with a Nikto User-Agent header:

```
GET /artists.php?artist=1'+AND+'1'='1 HTTP/1.1
Host: testphp.vulnweb.com
User-Agent: Mozilla/5.0 (Nikto/2.5.0)
Accept: */*
```

The bottom pane shows a 200 OK response containing database error messages or SQL syntax errors, confirming the SQL injection vulnerability.

The Burp Suite menu bar at the top shows "Proxy | Intruder | Repeater | Sequencer" tabs, with "Proxy" selected.

---

## Screenshot 6: OWASP ZAP — Cross-Referencing Nikto Findings

**Filename:** `nikto_zap_crossref.png`

**Description:**
The OWASP ZAP desktop application window showing the "Alerts" tab populated with findings.

**Left panel (Sites tree):**
A hierarchical tree of `http://testphp.vulnweb.com` with expanded nodes: `/admin/`, `/artists.php`, `/category.php`, `/cgi-bin/`, `/display.php`, `/search.php`, etc. Each node may have a small icon overlay indicating the number and severity of alerts (red circle for high, yellow triangle for medium, blue square for low).

**Right panel (Alerts tab):**
A list of alerts cross-referenced with Nikto findings:

| Alert | Risk | Confidence |
|---|---|---|
| SQL Injection (artists.php) | High | Medium |
| Reflected XSS (search.php) | High | Medium |
| Local File Inclusion (display.php) | High | Medium |
| Cookie without HttpOnly flag | Medium | High |
| Directory Browsing | Medium | High |
| Information Disclosure (phpinfo) | High | Confirmed |

Each alert is expandable to show the full request/response pair, evidence string, and remediation advice. The bottom panel shows the raw HTTP response for a selected alert.

---

## Screenshot 7: Nessus / OpenVAS — Corroborating Scan Results

**Filename:** `nikto_nessus_corroboration.png`

**Description:**
A Nessus (or Greenbone OpenVAS) scan results page showing the web server vulnerabilities section.

The interface shows:

- **Top panel**: Scan name "Web Server Audit — testphp.vulnweb.com" with an overall risk score (e.g., 8.2/10 — High).
- **Findings list**: A table sorted by severity (Critical → High → Medium → Low), including:
  - "SQL Injection (multiple parameters)" — Critical, CVSS 9.8
  - "WordPress XML-RPC Brute Force Vector" — Medium, CVSS 5.3
  - "Git Repository Disclosure" — Medium, CVSS 5.0
  - "PHPInfo Disclosure" — Medium, CVSS 5.0
  - "Missing X-Frame-Options" — Low, CVSS 3.1
- **Details pane** (for the selected finding): Shows the plugin name, synopsis, description, solution, CVSS vector string, and the exact URL where the vulnerability was found.

The key takeaway: Nessus/OpenVAS findings corroborate the Nikto results, with SQL injection and information disclosure appearing in both scans, reinforcing their validity.

---

## Screenshot 8: Terminal — Applying a Fix (Nginx Configuration)

**Filename:** `nikto_fix_nginx_config.png`

**Description:**
A text editor (e.g., Vim, Nano, or VS Code) open to an nginx configuration file located at `/etc/nginx/sites-available/default`. The cursor highlights newly added security headers:

```nginx
server {
    listen 80;
    server_name testphp.vulnweb.com;

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Referrer-Policy "strict-origin-when-cross-origin" always;

    # Disable directory listing
    autoindex off;

    # Block sensitive files
    location ~ /\.(git|svn|hg) {
        deny all;
    }

    location ~* (config\.php|info\.php|phpinfo\.php|setup\.php) {
        deny all;
    }

    # PHP handling
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php7.4-fpm.sock;
    }
}
```

A terminal window split below the editor shows the nginx config test command and its output:

```
$ sudo nginx -t
nginx: the configuration file /etc/nginx/nginx.conf syntax is ok
nginx: configuration file /etc/nginx/nginx.conf test is successful

$ sudo systemctl reload nginx
```

This represents the practical remediation step for the missing headers and directory indexing findings.
