# blist (Basic List)

**Version:** 0.0.1  
**Author:** Jonasson Claubert Joachin  
**Language:** Zig (0.17.1)  
**Date:** December 2026  

## Overview

`blist` is a lightweight command-line utility written in Zig to inspect, filter, and count entries inside a directory. This project was created as a hands-on introduction to learning the core fundamentals of Zig, including manual memory management, allocators, error handling, slices, enums, and directory I/O.

## Features

* **`list`**: Displays all files and subdirectories inside a target directory.
* **`filter`**: Displays files matching a specific extension inside a target directory.
* **`count`**: Counts and prints the total number of items found in the directory.
* **`help`**: Displays usage instructions and available commands.

## Project Structure

```text
.
├── bin/                  # Compiled executable output
└── src/
    ├── main.zig          # Entry point and command routing (enum + switch)
    ├── arguments.zig     # Command-line argument parsing and directory iteration
    ├── filename_list.zig # Folder struct and dynamic ArrayList management
    └── out.zig           # Standard output helper
```

## Prerequisites

* [Zig](https://ziglang.org) `0.17.1` installed on your system.

## Usage

### Run directly with Zig

Navigate to the `src/` directory and pass the command and arguments after `--`:

```bash
cd src

# List all items in a directory
zig run main.zig -- list /path/to/directory

# Filter items by extension in a directory
zig run main.zig -- filter .zig /path/to/directory

# Count total items in a directory
zig run main.zig -- count /path/to/directory

# Show help message
zig run main.zig -- help
```

### Build a standalone executable

Compile the binary into the `bin/` folder and run it directly:

```bash
cd src
zig build-exe main.zig -femit-bin=../bin/blist

../bin/blist list /path/to/directory
../bin/blist filter .zig /path/to/directory
../bin/blist count /path/to/directory
../bin/blist help
```

## Key Zig Concepts Practiced

* Explicit memory allocation and cleanup (`defer` / `errdefer` and ownership transfer).
* Dynamic collections with `std.ArrayList([]const u8)`.
* Error handling (`catch`, error unions) for filesystem operations (`std.Io.Dir.openDir`).
* Command-line argument parsing via `std.process.Args`.
* Type-safe command dispatch using `enum`, `std.meta.stringToEnum`, and exhaustive `switch` statements.

## License

This project is open-source and available for educational purposes.
