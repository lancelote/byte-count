# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

byte-count is a small C utility that counts bytes in a file. Educational project for practicing C.

## Learn

This is a learning project. Don't write C code for me. Instead - explain concepts and
show only small relevant chunks of code. Feel free to point out my mistakes.
Writing tests or infrastructure scripts is OK, though nudge me to learn new stuff when it is worth it.

## Build

```bash
./code/build.cmd
```

This compiles `code/byte_count.c` with `clang -g` and outputs the binary to `build/byte-count`.

## Run

```bash
./build/byte-count <file>
./build/byte-count --version
```

## Test

```bash
./code/test.cmd
```

This compiles `code/byte_count.c` and runs against a few basic tests.

## Architecture

Single-file C program (`code/byte_count.c`) with a bash build script (`code/build.cmd`). No dependencies beyond the C standard library and clang.
