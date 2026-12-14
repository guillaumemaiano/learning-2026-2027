# File Operations

## Resource Management via the `with` Statement

The `with` statement safeguards external resource handling by automatically closing the file upon exiting the execution block, including when errors occur. Operations inside the indented block execute before system resources are released.

## Opening Files with `open()`

The `open()` function takes the file path or name (e.g., `.txt`) as its first argument and the access mode (`"r"` for read, `"w"` for write) as its second:

```python
with open("update_log.txt", "r") as file:
    content = file.read()
```

## Reading, Splitting, and Reassembling Data

* **Reading (`read()`):** Extracts file content as a string (`str`), preserving it in a variable for use after the `with` block exits.
* **Splitting (`split()`):** Converts a string into a list using a specified delimiter. Without arguments, it splits on any whitespace character (spaces, line breaks, etc.).
* **Reassembling (`join()`):** Joins iterable elements into a single string by calling the method on the desired separator (e.g., `"\n"` for line breaks) and passing the list as an argument—reversing the call pattern used by `split()` or `index()`.

## Persistence and Writing (`write()`)

The `write()` method requires a string input. Any data converted into a list during processing must be reassembled via `join()` before being written to a file.

## Notes

* Saving `.read()` output to a variable allows you to inspect, print, or process the text after exiting the `with` block.
* Methods such as `index()`—for example, `usernames.index(2)`—follow the standard object-first call syntax that `join()` reverses.
* Python treats multiple characters as whitespace, including spaces and newline characters.