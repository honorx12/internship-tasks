# Screenshot Descriptions — SQL Injection on DVWA Login (Low Security)

This document describes the visual content that would appear in each screenshot of an SQL Injection demonstration. Actual image files are not included — use these descriptions as a guide to capture the screenshots yourself.

---

## Screenshot 1: DVWA Login Page (Baseline)

**File:** `screenshot-01-login-page.png`

**Description:**

- **Browser context:** The page title reads "Damn Vulnerable Web Application (DVWA)".
- **Login form:** A simple HTML form with two fields:
  - `Username` text input (empty).
  - `Password` password input (empty).
- **Button:** A "Login" submit button.
- **URL bar:** Shows `http://localhost/DVWA/login.php`.
- **Security badge (top-right or footer):** Displays "Security Level: Low" or "Security: low".
- **Additional UI:** A DVWA branding header with navigation links (Home, Instructions, etc.).
- **Highlight:** The cursor is positioned in the `Username` field, ready for input.

**Purpose:** Establishes the baseline state of the login page before the attack.

---

## Screenshot 2: Entering the Malicious Payload

**File:** `screenshot-02-payload-entered.png`

**Description:**

- **Same view** as Screenshot 1, but with the `Username` field populated.
- **Username field contains:** `' OR '1'='1` (the SQL injection payload).
- The single quotes and the logical operators are clearly visible.
- The `Password` field is filled with arbitrary text (e.g., `anything`) to show it is not empty but will be bypassed.
- A red arrow or a drawn circle highlights the payload in the username field to draw the viewer's attention.

**Purpose:** Shows exactly what the attacker types into the form.

---

## Screenshot 3: POST Request Captured in Browser DevTools

**File:** `screenshot-03-devtools-network.png`

**Description:**

- **Split view:** The main browser window shows the DVWA login page, while the Developer Tools panel is open on the right or bottom.
- **Network tab** is selected in DevTools, showing the captured POST request to `login.php`.
- **Request details view** (Headers sub-tab) shows:
  - `Request URL: http://localhost/DVWA/login.php`
  - `Request Method: POST`
  - `Form Data:` section with:
    - `username: ' OR '1'='1`
    - `password: anything`
    - `Login: Login`
- A timestamp in the DevTools waterfall shows the request took a few milliseconds.

**Purpose:** Demonstrates what the browser sends over the wire, reinforcing that the payload reaches the server verbatim.

---

## Screenshot 4: Successful Authentication — Logged In

**File:** `screenshot-04-logged-in.png`

**Description:**

- **Page content changes dramatically:** The user is now viewing the DVWA "Welcome" or "Home" page (post-login).
- **Header:** Shows a success message such as "Welcome to Damn Vulnerable Web Application" or a personal greeting.
- **Navigation sidebar/menu:** Now includes links to all DVWA exercises (SQL Injection, Command Execution, File Upload, etc.) that were previously inaccessible.
- **URL bar:** May show `http://localhost/DVWA/index.php` (redirected after login).
- **Session indicator:** A "Logged in as: admin" or similar status is visible.
- **Security badge:** Still reads "Security Level: Low".

**Purpose:** Proves that authentication was bypassed — the attacker is now logged in without knowing the real password.

---

## Screenshot 5: SQL Query Log (Optional / Deep-Dive)

**File:** `screenshot-05-sql-query-log.png`

**Description:**

- **SQL query log display** — either from MySQL's general log, a DVWA debug feature, or a WAF log.
- **The logged query reads:**
  ```sql
  SELECT * FROM users WHERE user='' OR '1'='1' AND password='anything';
  ```
- The injected characters are highlighted or colour-coded:
  - Original query structure in blue.
  - Injected `' OR '1'='1'` portion highlighted in red.
- An annotation (callout box) explains the logic:
  - `user=''` — false (empty string not found)
  - `'1'='1'` — always TRUE (tautology)
  - Final result: row returned → authentication granted.

**Purpose:** Connects the dots between the form input and the database query, making the mechanics of the attack explicit.

---

## Screenshot 6: Failed Login Attempt (Comparison)

**File:** `screenshot-06-failed-login.png`

**Description:**

- **Same login form** as Screenshot 1, but after a failed attempt.
- **Username:** `admin` (a real username, no injection).
- **Password:** `wrongpassword`.
- **Display:** An error message is shown: "Login failed" or "Username and/or password incorrect."
- **URL bar:** Still `http://localhost/DVWA/login.php` (no redirect).

**Purpose:** Provides a "before/after" comparison — normal login fails with wrong credentials, while the injected payload succeeds without a valid password. This contrast highlights the vulnerability.

---

## Screenshot 7: Code Review — Vulnerable PHP Source

**File:** `screenshot-07-vulnerable-source.png`

**Description:**

- **A code editor** (VS Code, Sublime, or similar) open to `dvwa/login.php` (or the relevant source file).
- **The vulnerable line is highlighted:**
  ```php
  $query = "SELECT * FROM `users` WHERE user='$_POST["username"]' AND password='$password';";
  ```
- **An annotation box** explains:
  - User input (`$_POST["username"]`) is concatenated directly into the SQL string.
  - No `mysqli_real_escape_string()` or prepared statement is used.
- **Side note:** Shows the fixed version in a diff-style overlay:
  ```php
  $stmt = $mysqli->prepare("SELECT * FROM users WHERE user=? AND password=?");
  ```

**Purpose:** Reinforces the root cause — lack of parameterised queries — and shows developers exactly what to fix.

---

## Using These Descriptions

To create the actual screenshots:

1. Deploy DVWA locally (Docker or XAMPP).
2. Set the security level to **Low** via the DVWA Security page.
3. Navigate to the login page.
4. Follow each step above and capture the relevant screen.
5. Name the files as suggested above and place them in this folder.

Each screenshot should be saved in PNG format at 1920×1080 resolution for a consistent, professional look.
