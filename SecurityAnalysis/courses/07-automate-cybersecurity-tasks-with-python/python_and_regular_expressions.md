# Python and Regular Expressions

## Basics of Regular Expressions

* **Core Concept:** A regular expression (regex) is a sequence of characters forming a search pattern, stored as a string in Python to locate structured text (like IP addresses, emails, or player IDs) without knowing exact strings beforehand.
* **Security Use Case:** Efficiently parse server logs—such as tracking suspicious login attempts or extracting player support emails at **Flying Fortress Games**.
* **Module & Function:** Import the built-in module with `import re`, then use `re.findall(pattern, text)` to return a list of all matching strings.
* **Alphanumeric Matching:** A pattern containing only standard characters matches those exact characters.

```python
import re

# Searching a server roster for player tags starting with "ffg"
lobby_players = "ffg_viper, shadow99, ffg_ace, kestrel"
matches = re.findall("ffg", lobby_players)
print(matches)  # Output: ['ffg', 'ffg']
```

---

## Regular Expression Symbols

### Character Type Symbols

Match a single character of a specific type:

| Symbol | Description | Example Match |
| :--- | :--- | :--- |
| `\w` | Alphanumeric character (`A-z`, `0-9`) or underscore (`_`). | In `"FFG_92"`, matches `F`, `F`, `G`, `_`, `9`, `2`. |
| `\d` | Any single digit (`0-9`). | In `"FFG_92"`, matches `9`, `2`. |
| `\s` | Any whitespace character (space, tab, newline). | Matches the space in `"Server 1"`. |
| `.` | Any character except a newline. | Matches any single character on a line. |
| `\.` | Literal period (`.`), escaped with `\`. | Matches `.` in `"flyingfortressgames.com"`. |

### Quantifier Symbols

Placed after a character or symbol to specify repetition counts:

| Symbol | Description | Example |
| :--- | :--- | :--- |
| `+` | One or more occurrences. | `\d+` matches `4`, `42`, `1024`. |
| `*` | Zero or more occurrences. | `patch_v\d*` matches `patch_v`, `patch_v1`, `patch_v12`. |
| `{n}` | Exactly $n$ occurrences. | `\d{4}` matches a 4-digit port like `8080`. |
| `{m,n}` | Between $m$ (min) and $n$ (max) occurrences. | `\d{1,3}` matches `1`, `19`, or `192`. |

* **Left-to-Right Scanning:** Python scans left-to-right and resumes immediately after each completed match. In `"80808"`, `\d{2}` matches `"80"`, then `"80"`, leaving `"8"` unmatched.

---

## Real-World Examples: Flying Fortress Games

Break target data into smaller chunks and map each chunk to regex symbols.

### 1. Auditing Failed Mod/Admin Logins

**Goal:** Extract usernames and failed login counts from an authentication log, ignoring employee IDs and departments.  
**Components:** Username (`\w+`), colon (`:`), space (`\s`), and failure count (`\d+`) $\rightarrow$ `\w+:\s\d+`.

```python
import re

auth_log = (
    "EMP-401 m_vance: 14 LiveOps "
    "EMP-402 r_chen: 3 EngineDev "
    "EMP-403 s_kovacs: 9 AntiCheat"
)

matches = re.findall(r"\w+:\s\d+", auth_log)
print(matches)  # Output: ['m_vance: 14', 'r_chen: 3', 's_kovacs: 9']
```

### 2. Extracting Player Support & Staff Emails

**Goal:** Pull email addresses from a crash report log for follow-up notifications.  
**Components:** Username (`\w+`), `@`, domain (`\w+`), literal dot (`\.`), and TLD (`\w+`) $\rightarrow$ `\w+@\w+\.\w+`.

```python
import re

crash_report = (
    "Ticket #8841 submitted by player1@gamerhub.net | "
    "Escalated to triage@flyingfortressgames.com"
)

emails = re.findall(r"\w+@\w+\.\w+", crash_report)
print(emails)  # Output: ['player1@gamerhub.net', 'triage@flyingfortressgames.com']
```

> **Tip:** Overly broad patterns can capture unwanted text or miss edge cases (like hyphens in emails). Always test regex patterns against realistic sample logs.

---

## Key Takeaways

* Import `re` and use `re.findall(pattern, string)` to extract all pattern matches as a list.
* Combine **character symbols** (`\w`, `\d`, `\s`, `\.`) with **quantifiers** (`+`, `*`, `{n}`, `{m,n}`) to build targeted search patterns.
* Break complex log entries into small, predictable chunks before writing your pattern.