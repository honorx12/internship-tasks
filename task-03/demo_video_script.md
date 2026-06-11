# Demo Video Script — Exploiting SQL Injection in DVWA (Low Security)

**Duration:** 5–7 minutes  
**Target Audience:** Security students, beginner pentesters, developers  
**Format:** Screen recording with voiceover  

---

## Segment 1: Introduction (0:00 – 0:45)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 0:00  | Title card: *"Exploiting SQL Injection in DVWA (Low Security)"*            | *[No speech — title card displays for 3 seconds]*                                               |
| 0:03  | Split screen: form field on the left, database query on the right          | "SQL Injection is one of the oldest and most dangerous web vulnerabilities still found in production applications today." |
| 0:15  | Fade to presenter (talking head) or animated icon of a SQL database        | "In this video, we'll walk through a live SQL Injection attack on a deliberately vulnerable app called DVWA, set to its lowest security level." |
| 0:25  | Show OWASP Top 10 list (SQLi highlighted)                                  | "We'll see how a single carefully crafted quote can bypass authentication entirely — and more importantly, we'll discuss how to prevent it." |
| 0:40  | Transition wipe to desktop / DVWA login page                               | "Let's get started."                                                                            |

---

## Segment 2: DVWA Overview & Setup (0:45 – 1:45)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 0:45  | Screen shows Docker or XAMPP terminal pulling/running DVWA container       | "For this demo, I'm running DVWA inside a Docker container. If you want to follow along, a simple `docker run` will get you the same setup." |
| 1:00  | Browser opens to `http://localhost/DVWA` — landing page                    | "Once DVWA is running, the first step is to set the security level."                            |
| 1:10  | Navigate to **DVWA Security** page; click dropdown; select **Low**         | "Go to the DVWA Security page, select 'Low' from the dropdown, and click Submit."               |
| 1:20  | Close-up showing confirmation message: *"Security level set to low"*       | "Low security means no input sanitisation at all — perfect for learning how the attack works."   |
| 1:30  | Navigate to the **Login** page                                             | "Now let's head over to the login page, which is our target for this exercise."                 |
| 1:40  | Highlight the Username and Password fields with a slow mouse sweep         | "At first glance, it looks like a completely normal login form."                                |

---

## Segment 3: The Attack — Bypassing Authentication (1:45 – 4:00)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 1:45  | Type `admin` in username, `wrong` in password; click Login                 | "Let's first try a legitimate username with a wrong password."                                  |
| 1:52  | Show "Login failed" message                                                | "We get a 'Login failed' message — exactly what we'd expect."                                   |
| 2:00  | Clear the fields; type `' OR '1'='1` into Username, `anything` into Password | "Now for the injection. I'll enter a single quote, then `OR '1'='1` into the username field."   |
| 2:15  | Click Login                                                                | "Let's click Login and see what happens."                                                       |
| 2:22  | **Page changes to the DVWA Home page** — success                           | "We're logged in! The page redirected to the main menu. We now have full access — without knowing a real password." |
| 2:35  | Zoom-in on the username field, then morph into the SQL query               | "So what just happened? Behind the scenes, the PHP code builds a query like this: `SELECT * FROM users WHERE user='' OR '1'='1' AND password='anything';`." |
| 2:50  | Highlight `' OR '1'='1'` in the query in red; highlight `user=''` greyed out | "The single quote I entered closes the original string. Then `OR '1'='1'` adds a condition that is always true." |
| 3:10  | Animate a TRUE checkmark next to `'1'='1'`                                 | "Since `'1'='1'` evaluates to TRUE, the whole WHERE clause matches, and the database returns the first user — typically `admin`." |
| 3:25  | Show a second payload: `admin' --` entered in the form                     | "There are other ways to achieve the same result. Using `admin' --` comments out the password check entirely." |
| 3:40  | Click Login with `admin' --`; show same success result                     | "Same result — we're logged in. The double-dash tells SQL to ignore everything after it, so the password clause is never evaluated." |
| 3:55  | Brief split-screen comparing both payloads side by side                    | "Both techniques exploit the same root cause: unsanitised input concatenated into a SQL query." |

---

## Segment 4: Beyond Authentication Bypass (4:00 – 5:00)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 4:00  | Type `' UNION SELECT user,password FROM users#` in username field        | "SQL Injection isn't limited to bypassing login. Once we have an injection point, we can extract data from other tables using the UNION operator." |
| 4:15  | Show the resulting page or raw response with hashes visible                | "Here I'm pulling usernames and password hashes directly from the users table."                  |
| 4:30  | Overlay text: *"UNION SELECT — Data Exfiltration"*                        | "This is called a UNION-based injection. It appends the results of an entirely separate query to the original result set." |
| 4:45  | Show the query being built: original query + `UNION SELECT …`              | "If the database user has broad privileges, an attacker can enumerate every table in the database this way." |

---

## Segment 5: How the Vulnerability Works (5:00 – 5:30)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 5:00  | Open DVWA source code (`login.php`) in an editor                           | "Let's look at the PHP source to understand *why* this works."                                  |
| 5:10  | Highlight the vulnerable line: `$query = "SELECT ... $_POST['username'] ...";` | "Here it is — the username from the POST request is concatenated directly into the SQL string. No escaping, no prepared statement." |
| 5:20  | Highlight the *absence* of `mysqli_real_escape_string` or a `prepare` call | "When you see `$_POST` or `$_GET` variables inside a SQL string without parameterisation, you have a SQL Injection vulnerability." |

---

## Segment 6: Prevention (5:30 – 6:45)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 5:30  | Fade to a new code editor tab with the fixed version                       | "The fix is straightforward: use parameterised queries, also called prepared statements."       |
| 5:40  | Type out the prepared statement version line by line                       | "Instead of concatenating variables, we write the query with `?` placeholders, then bind the actual values separately." |
| 5:55  | Animated comparison — vulnerable code on left, fixed code on right         | "With a prepared statement, the database always treats the placeholder values as *data*, never as executable SQL code." |
| 6:10  | Show a bullet list of complementary defences                               | "Beyond prepared statements, you should also: validate input type and length; use a database account with least privilege; apply output encoding; and consider a WAF for defence in depth." |
| 6:30  | Show the DVWA security level being set to **Impossible**                   | "To see the correct implementation, you can compare DVWA's own 'Impossible' security level, which uses parameterised queries." |

---

## Segment 7: Conclusion & Outro (6:45 – 7:00)

| Time  | Visual Cue                                                                 | Spoken Dialogue                                                                                 |
|-------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| 6:45  | Summary card with key takeaways                                            | "To recap: SQL Injection happens when we trust user input and mix it directly into SQL queries." |
| 6:52  | Fade to title card with URL / social handles                               | "Always use parameterised queries. Test your applications with tools like SQLMap or manual payloads. And never, ever trust user input." |
| 7:00  | End screen                                                                 | "Thanks for watching — happy (ethical) hacking."                                                 |

---

## Appendix: Resources & Links

- **DVWA:** https://github.com/digininja/DVWA
- **OWASP SQL Injection:** https://owasp.org/www-community/attacks/SQL_Injection
- **OWASP Cheat Sheet (SQLi Prevention):** https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html
- **SQLMap:** https://sqlmap.org/

---

## Production Notes

- **Recording software:** OBS Studio (free) or ScreenFlow
- **Resolution:** 1920×1080 at 30 fps
- **Audio:** Use a USB condenser mic; record in a quiet room; apply a noise gate and light compression
- **Typography:** Use a monospace font (e.g., Fira Code or JetBrains Mono) for code segments
- **Highlight colour:** Orange-red (`#FF4500`) for payloads; green (`#00CC00`) for fixed code
- **Animations:** Use transitions sparingly — simple fade or slide for code reveals; avoid distracting effects
