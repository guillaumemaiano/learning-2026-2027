# Python & Programming Reference Glossary

A structured reference of 22 foundational programming and Python terms, grouped by category with concise examples.

---

## 1. Core Concepts & Environment

* **Programming:** Designing, writing, testing, and maintaining formal instructions that a computer can parse and execute to solve a problem or perform a task.
* **Automation:** Using software or hardware to execute repetitive, rule-based tasks with minimal human intervention.
* **Syntax:** Formal grammar rules that govern how tokens and statements must be structured to form valid code in a language.
* **Interpreter:** A program that runs code directly rather than producing a standalone native binary—in CPython, by compiling source code into bytecode and executing it on a virtual machine.
* **Command-line interface (CLI):** A text-based interface where you interact with an operating system or program by typing commands into a shell or terminal.
* **Integrated development environment (IDE):** A software suite combining a code editor with execution/build tools, debugging, static analysis, and refactoring features.
* **Notebook:** An interactive environment (such as Jupyter) mixing executable code cells, rendered outputs, and formatted notes in one document.
* **Comment:** Non-executable text in source code (prefixed with `#` in Python) written for humans to explain intent, rationale, or caveats.

```python
# Calculate a 10% discount on a subtotal
subtotal = 50.0
total = subtotal * 0.9
```

---

## 2. Variables, Types & Errors

* **Variable:** A named identifier bound to a reference pointing to an object in memory.
* **Data type:** A classification defining what values an object can hold, its internal representation, and which operations are valid on it.
* **Type error (`TypeError`):** A runtime exception raised when an operation or function is used on an object of an inappropriate or unsupported type.

```python
count = 3            # variable `count` bound to an `int` object
# "Items: " + count  # raises TypeError: can only concatenate str (not "int") to str
message = f"Items: {count}"
```

---

## 3. Scalar Data Types

| Term | What It Represents | Key Behavior in Python | Example |
| :--- | :--- | :--- | :--- |
| **Integer data (`int`)** | Whole numbers (positive, negative, zero) with no fractional part | Arbitrary precision | `x = -42` |
| **Float data (`float`)** | Numbers with a fractional component | IEEE 754 double-precision | `pi = 3.14159` |
| **Boolean data (`bool`)** | Logical truth values | Restricted to `True` or `False`; subclass of `int` (`True == 1`, `False == 0`) | `is_ready = True` |
| **String data (`str`)** | Text as a sequence of Unicode code points | Immutable and ordered | `name = "Ada"` |

---

## 4. Collection Data Types

| Term | Ordering | Mutability | Uniqueness / Structure | Example |
| :--- | :--- | :--- | :--- | :--- |
| **List data (`list`)** | Ordered | Mutable | Sequence of heterogeneous object references | `[1, "two", 3.0]` |
| **Tuple data (`tuple`)** | Ordered | Immutable* | Fixed sequence of references (*referenced mutable items can still mutate in place) | `(1, [2, 3])` |
| **Set data (`set`)** | Unordered | Mutable | Unique, hashable elements; supports union, intersection, difference | `{"a", "b"}` |
| **Dictionary data (`dict`)** | Insertion-ordered | Mutable | Maps unique, hashable keys to arbitrary values | `{"id": 101, "ok": True}` |

---

## 5. Control Flow

* **Conditional statement:** A control-flow construct (`if`, `elif`, `else`) that evaluates a boolean expression to choose which code branch runs.
* **Iterative statement:** A control-flow loop (`for`, `while`) that repeatedly executes a block of code over an iterable or while a condition stays `True`.
* **Loop variable:** A variable updated on each iteration (such as the target variable in a `for` loop) to track the current item or state.

```python
scores = [85, 92, 74]

for score in scores:          # `score` is the loop variable in a `for` iterative statement
    if score >= 90:           # conditional statement
        grade = "A"
    elif score >= 80:
        grade = "B"
    else:
        grade = "C"
    print(score, grade)
```