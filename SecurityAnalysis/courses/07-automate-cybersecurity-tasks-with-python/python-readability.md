# Code Readability & PEP 8

## Core Principle
- Code is read far more often than it is written—by teammates, reviewers, and future-me during debugging or maintenance.
- Readable code reduces cognitive load, catches logic mistakes early, and speeds up collaboration.

> Note: Van Rossum apparently respected Ada's *programs are read far more often than they are written* ideal, but not *in strong typing we trust*. Go figure.

## Style Guides & PEP 8
- A **style guide** sets shared conventions for formatting and structure so codebases look uniform regardless of who wrote which lines.
- **PEP 8** is Python's official style guide (`PEP` = Python Enhancement Proposal).
- PEP 8 guidelines are **recommendations, not hard syntax rules**—breaking them won't raise a `SyntaxError`, except where indentation defines blocks.
- Automated linters and formatters (such as `ruff`, `flake8`, or `black`) help enforce consistency without manual nitpicking.

## Indentation
- Python uses **indentation** (not braces) to define code blocks such as `if`/`else` bodies, loops, functions, and classes.
- **PEP 8 standard:** Use **4 spaces** per indentation level.
- Avoid mixing tabs and spaces—configure your editor to insert spaces when pressing `Tab`.

## Comments
- Good comments explain **why** a decision or workaround exists and the **intent** behind a block—not what the syntax already states plainly.
- Keep comments short, direct, and **up to date** when refactoring; stale comments are worse than none.
- Use inline comments sparingly and separate them cleanly from code.