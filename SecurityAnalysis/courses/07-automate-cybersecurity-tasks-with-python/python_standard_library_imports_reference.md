# Python Standard Library & External Imports Reference

A concise summary of core standard library modules, import patterns, and notebook installation syntax.

## Module-to-Task Mappings

| Module / Package | Source | Primary Use Case |
| :--- | :--- | :--- |
| `re` | Standard Library | Pattern matching and searching in text or log files |
| `csv` | Standard Library | Reading and writing `.csv` files |
| `os` | Standard Library | Operating system and command-line interactions |
| `glob` | Standard Library | File path pattern matching (wildcards) |
| `time` | Standard Library | Time access and conversions |
| `datetime` | Standard Library | Date and timestamp manipulation |
| `statistics` | Standard Library | Basic descriptive statistics (`mean()`, `median()`) |
| `bs4` (Beautiful Soup) | External (`pip`) | Parsing HTML and XML documents |
| `numpy` | External (`pip`) | Numerical computing and multi-dimensional arrays |

---

## Import Patterns

### 1. Full Module Import
Keeps the module namespace explicit to avoid naming collisions.

```python
import statistics

data = [12, 18, 22, 19, 178, 21, 15, 20, 24, 19, 25, 50]
avg_val = statistics.mean(data)     # 35.25
mid_val = statistics.median(data)   # 20.5
```

### 2. Selective Function Import
Imports specific functions directly into the local namespace.

```python
from statistics import mean, median

avg_val = mean(data)
mid_val = median(data)
```

---

## External Libraries (Jupyter / Google Colab)

In interactive notebook environments, use the `%pip` magic command to install packages directly into the active kernel environment before importing.

```python
# Install external packages in a notebook cell
%pip install numpy beautifulsoup4

# Standard imports
import numpy as np
from bs4 import BeautifulSoup
```