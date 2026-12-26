# P.E.A.N.U.T.

A handheld D&D companion on a Raspberry Pi Pico, being rebuilt from a 2023
MicroPython script in C++. The game rules live in a plain C++ library that is
tested on a PC and shared with the firmware.

## Before you start

- Read the plan for the current stage in `docs/` (for stage 1,
  `docs/stage-1-plan.md`). It says who does each commit and when it is done.
- `docs/` is gitignored, so file search may skip it. Open it by path. If it is
  missing, say so and ask; do not guess the plan.
- The architecture doc linked from the plan is the source of truth. If the code
  or a request disagrees with it, stop and ask. Do not change the doc unasked.

## Rules

- Never commit, push, merge, or open a pull request. Leave changes in the
  working tree for Hasan to review.
- Work on one planned commit at a time, and do not start the next one unasked.
- Do not write code for a commit marked "Hasan". Explain, give a hint, or
  review instead. Give the full answer only when asked.
- Every commit must build and pass all tests by itself. A rule and its tests go
  in the same commit.
- `core/` must never include Pico SDK, display, or USB code.
- Use Conventional Commits: `type(scope): summary`, in lowercase.
- Report what you ran and what happened. Never say a check passed if you did
  not run it.
