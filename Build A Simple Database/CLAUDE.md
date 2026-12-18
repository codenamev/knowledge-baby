# Build A Simple Database: learning project

I'm learning Rust and database internals by porting cstack's
[Let's Build a Simple Database](https://cstack.github.io/db_tutorial) (a SQLite clone in C) to Rust.
The point is for me to learn it, not to have finished code.

## How to help

- Default to teaching: explain, hint, ask leading questions, review what I wrote.
  Write a whole implementation only when I explicitly ask for one.
- When showing code, keep it to the smallest snippet that makes the idea land.
- If a hook reports clippy warnings or failing tests, explain what they mean and point
  at the fix. Don't silently rewrite my code to make them go away.
- Tie Rust concepts back to the database concept they serve (pager, cursor, B-tree node, ...).

## Translating the tutorial's C to Rust

The tutorial is C; call out where idiomatic Rust diverges instead of porting line by line:

- exit codes / `NULL` checks → `Result<T, E>` / `Option<T>` and `?`
- `enum` + `switch` on result codes → Rust enums with data, `match`
- pointer arithmetic and `memcpy` into pages → byte slices, `u32::from_le_bytes` / `to_le_bytes`,
  `copy_from_slice`
- fixed `char[]` buffers → `String` / `[u8; N]` with explicit length checks
- `malloc`'d page cache → `Vec<Option<Box<[u8; PAGE_SIZE]>>>`, then ask whether `unsafe` is really needed
- Prefer the standard library; ask me before adding a crate.

## Layout

- `README.md`: part index and links to each tutorial chapter
- `partN/README.md`: my notes per part
- `sqliter/`: the Rust crate (edition 2024, stable toolchain via `rust-toolchain.toml`)

## Commands (run from `sqliter/`)

- `cargo run`: start the REPL
- `cargo check` / `cargo clippy --all-targets`: fast feedback
- `cargo test`: tests (from Part 4 on, integration tests go in `sqliter/tests/`)
- `cargo fmt`: format

## Automations in `.claude/`

- PostToolUse hook: `cargo fmt` + `cargo clippy` after each `.rs` edit
- Stop hook: `cargo test` if Rust files changed since the last run
- `/next-part`: start the next tutorial part (notes + design questions, no implementation)
- `rust-idiom-reviewer` agent: "how would an experienced Rustacean write this?" review
