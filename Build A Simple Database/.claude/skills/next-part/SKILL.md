---
name: next-part
description: Start the next part of the cstack db_tutorial port. Summarizes the chapter's concepts, writes the partN/README.md notes skeleton, and lists the C-to-Rust design decisions to make, without implementing anything.
argument-hint: "[part number, defaults to the next unstarted part]"
disable-model-invocation: true
---

# Start the next tutorial part

The user is learning by doing. This skill prepares the ground; **it never writes code in `sqliter/`**.

## 1. Pick the part

- If `$ARGUMENTS` names a number, use it.
- Otherwise list the `part*/` directories next to this project's `README.md` and take the highest N + 1.
- Chapter URL: `https://cstack.github.io/db_tutorial/db_tutorial/parts/part<N>.html`
  (the titles are listed in the top-level `README.md`).

## 2. Read the chapter and the current code

- Fetch the chapter.
- Read `sqliter/src/` to see where the user's port currently stands. It may differ from the
  tutorial's C on purpose; respect their choices.
- Skim the previous `part<N-1>/README.md` to match the user's note style.

## 3. Write `part<N>/README.md`

A notes skeleton in the user's style:

- `# Part N: <title>` and the chapter link
- **Concepts**: 3–6 bullets on the database ideas this part introduces (what it is, and why
  SQLite needs it), with a diagram link if the chapter has one
- **What changes in the code**: the components touched (REPL, compiler, VM, table, pager,
  cursor, B-tree), described in prose rather than code
- **Rust design decisions**: left as open questions for the user (see step 4)
- **My notes**: an empty section for the user

## 4. Surface the C → Rust decisions

In the reply (and in the README's "Rust design decisions" section), list 3–5 concrete decisions
the C code makes implicitly that Rust forces into the open. For example:

- ownership: who owns the `Pager` and the `Table`, and does the cursor borrow or own?
- errors: which C exit paths become `Result` variants, and what's in the error enum?
- memory layout: serialize rows/nodes with `to_le_bytes` into `[u8; N]`, or reach for `unsafe`?
- a type the C models with `#define` constants that would be clearer as an enum or newtype

For each one, give the trade-off in a sentence or two and a hint. Don't give the answer.

## 5. Finish

End with: the file you wrote, the decisions to make, and a suggested first small step
(e.g. "write the failing test for `insert` first"). Ask which decision they want to talk through.
