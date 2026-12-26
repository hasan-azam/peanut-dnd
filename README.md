# P.E.A.N.U.T.

**P**neumatic **E**lectronic **A**nimal **N**etworked to **U**nderstand
**T**helmor: a handheld gadget that plays Peanut, my artificer's Steel Defender
in Dungeons & Dragons 5e. It runs on a Raspberry Pi Pico with a Pimoroni Pico
Display 2.

> **Status:** early rebuild. There is no working firmware here yet.

## Plan

1. **Core library:** dice, hit points, repairs, rests and menus, with unit tests
2. **Packages and CI:** Conan package, Python wheels, builds on Windows and Linux
3. **Firmware:** screen, buttons and light on the Pico
4. **Hardware tests:** each build flashed to a real Pico and tested over USB
5. **Releases:** published to Artifactory from a release tag

## Developing

You need a C++17 compiler, CMake 3.25 or later, Ninja and
[pre-commit](https://pre-commit.com).

```sh
pre-commit install                                          # once, after cloning

cmake --preset dev                                          # configure
cmake --build --preset dev && ctest --preset dev            # build and test

cmake --preset asan                                         # same, with sanitizers
cmake --build --preset asan && ctest --preset asan

pre-commit run --all-files                                  # formatting
pre-commit run clang-tidy --all-files --hook-stage manual   # linting
```
