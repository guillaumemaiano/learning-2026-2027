# Python Strings for Security Analysis

Strings are immutable, ordered character sequences used for identifiers and log data (IPs, usernames, URLs, employee/device IDs) that do not undergo arithmetic operations.

---

## Core Functions & Operators

| Construct | Behavior | Security Context & Edge Cases |
| :--- | :--- | :--- |
| `str(x)` | Casts `x` to a string. | Enables slicing and substring searches on numeric IDs (e.g., employee IDs, status codes). |
| `len(s)` | Returns character count. | Enforces field-length constraints (e.g., validating a 7-character device ID or IPv4 length bounds). |
| `s1 + s2` | Concatenates strings. | Builds log entries, emails, or URLs. Other arithmetic operators (`-`, `/`) raise a `TypeError`. |

---

## Indexing, Slicing & Immutability

* **Zero-Based & Negative Indexing:** Forward indices start at `0`; reverse indices start at `-1` (last character).
  ```text
  String:   h   3   2   r   b   1   7
  Forward:  0   1   2   3   4   5   6
  Reverse: -7  -6  -5  -4  -3  -2  -1
  ```
* **Slicing (`s[start:stop]`):** Extracts characters from `start` up to **`stop - 1`** (`stop` is exclusive).
  * `device_id[0:3]` returns indices `0, 1, 2`.
  * Omitting `start` defaults to `0`; omitting `stop` reads through the end of the string.
* **Immutability:** Strings cannot be modified in place. Reassigning an index (`s[0] = "x"`) raises a `TypeError`; transformations require creating a new string via slicing, concatenation, or methods.

---

## Essential String Methods

Methods are invoked via dot notation (`value.method()`) and never mutate the original string.

* **`.lower()` / `.upper()`**
  * Returns a case-normalized copy of the string.
  * Used before comparisons to prevent false negatives caused by inconsistent casing in logs or usernames.
* **`.index(sub)`**
  * Returns the starting index of the **first** exact match of `sub`.
  * **Case-sensitive:** `"ERROR"` will not match `"error"`.
  * **Failure behavior:** Raises a `ValueError` if `sub` is not present.
  * **Partial-match trap:** Returns the earliest matching substring, even if it is embedded inside another token (e.g., searching `"ts"` in `"tsnow, tshah"` returns `0` for `"tsnow"`, not `7` for `"tshah"`).