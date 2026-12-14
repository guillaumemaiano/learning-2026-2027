# Python Style, Syntax & Idioms Reference

## Comments

* **Single-line (`#`):** Use `#` followed by a space for complex logic, functions, loops, or conditionals; skip it for obvious code. [PEP 8](https://peps.python.org/pep-0008/) caps code lines at 79 characters and flowing prose in comments and docstrings at 72 characters.
* **Multi-line:** Stack `#` lines, or use a triple-quoted docstring (`"""..."""`) inside a function or module to document inputs, types, and return values.

## Indentation & Syntax

* **4 spaces per block:** Indent code inside `if`, loops (`for`/`while`), and `def` blocks by 4 spaces (8 spaces for a nested block). Prefer spaces over tabs; Python 3 disallows mixing tabs and spaces.
* **Colons required:** End `def`, `if`, `for`, and `while` headers with `:`.
* **Literals:**
  * Strings use quotes: `"bmoreno"`
  * Numbers and booleans omit quotes: `5`, `0.8`, `True`
  * Lists use comma-separated items in brackets: `["bmoreno", "tshah"]`

## PEP 8 Essentials

* **Line breaks:** Wrap long lines inside parentheses, brackets, or braces for implicit line continuation instead of using `\` backslashes. Teams may agree on up to 99 characters for code lines while keeping comments and docstrings at 72.
* **Blank lines:** Use 2 blank lines around top-level functions and classes, and 1 blank line between methods inside a class.
* **Naming:** Use `snake_case` for functions and variables, `CapWords` (`PascalCase`) for classes, and `UPPER_CASE` for constants.
* **Imports & encoding:** Place imports near the top (one module per line; separate groups with a blank line) and save files as UTF-8.

## Practical "Pythonic" Habits

Grounded in [PEP 20 (The Zen of Python)](https://peps.python.org/pep-0020/) (also viewable by running `import this` in a Python shell):

* **Clarity over cleverness:** *"Readability counts"* and *"Simple is better than complex"*—favor clear loops, comprehensions, and standard library helpers over dense one-liners.
* **Use built-in idioms:** Prefer iterating directly over items (`for item in items:`), unpacking sequences, context managers (`with`), and standard library modules (`itertools`, `pathlib`, `collections`) rather than reinventing low-level patterns.
* **Be explicit and fail clearly:** *"Explicit is better than implicit"* and *"Errors should never pass silently"*—avoid silent catches or ambiguous defaults.
* **Balance ideals with real work:** *"Practicality beats purity"*—follow idioms when they help readability, and bend rules only when a concrete constraint requires it.

## References & Practice

* [PEP 8 – Style Guide for Python Code](https://peps.python.org/pep-0008/)
* [PEP 20 – The Zen of Python](https://peps.python.org/pep-0020/)
* [Exercism Python Track](https://exercism.org/tracks/python) – Free exercises with automated checks and mentor feedback focused on idiomatic Python.