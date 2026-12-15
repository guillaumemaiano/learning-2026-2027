# Glossary Part 4 -- Python Automation, Control Flow, and Debugging

> Refined definitions from Course 7, Module 4.

| Term | Definition |
| :--- | :--- |
| **Automation** | The programmatic execution of repeatable workflows, system tasks, or data processing using scripts and tools to eliminate manual intervention and reduce human error. |
| **Conditional statement** | A control-flow construct (`if`, `elif`, `else`) that evaluates boolean expressions and executes distinct code blocks depending on whether those conditions evaluate to `True` or `False`. |
| **Debugger** | A diagnostic tool (such as Python's `pdb` or an IDE's integrated debugger) that pauses program execution at breakpoints, steps through code line by line, and inspects call stacks and variable state to isolate defects. |
| **Debugging** | The systematic process of reproducing, isolating, diagnosing, and resolving defects (bugs) in software behavior or logic. |
| **Exception** | A runtime error event raised when syntactically valid code encounters an unrecoverable or abnormal condition during execution (such as `ZeroDivisionError`, `FileNotFoundError`, or `TypeError`), interrupting normal control flow unless caught with `try`/`except`. |
| **File path** | A string or path object (`pathlib.Path`) specifying the hierarchical location of a file or directory within a filesystem, either relative to the current working directory or absolute from the root. |
| **Function** | A named, reusable block of code defined with `def` (or anonymously with `lambda`) that encapsulates behavior, optionally accepts parameters, and returns a value (defaulting to `None`). |
| **Integrated development environment (IDE)** | A unified software application that combines a source-code editor with build automation, syntax highlighting, static analysis, and integrated debugging tools. |
| **Iterative statement** | A looping control-flow construct (`for` or `while`) that repeatedly executes a block of code—either over elements of an iterable or while a condition remains `True`—until termination or a `break` statement. |
| **Log** | A chronological, structured record of discrete events, state changes, or errors emitted by an application or operating system (often via Python's `logging` module) for auditing and troubleshooting. |
| **Logic error** | A defect in algorithm design or control flow where code executes cleanly without raising syntax or runtime exceptions, but computes incorrect or unintended output. |
| **Parsing** | The process of analyzing structured or unstructured input (such as text, JSON, CSV, or logs) according to formal rules or grammar to extract and convert data into usable in-memory data structures. |
| **Syntax error** | A compile-time error (`SyntaxError`) raised before execution when source code violates Python's lexical or grammatical rules, preventing the parser from building an abstract syntax tree. |
| **Variable** | A symbolic name bound to a reference pointing to an object in memory, scoped to a specific namespace (local, enclosing, global, or built-in). |