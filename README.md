# SigmaOS-downgrade

Package downgrade tool for SigmaOS, inspired by Arch Linux `downgrade`.

## Overview

`sigmaos-downgrade` allows downgrading packages to previous versions using local package cache or system snapshots.

## Features

- **Version listing**: Show available versions for downgrade
- **Cache-based**: Use locally cached package versions
- **Snapshot restore**: Restore packages from system snapshots
- **Multi-PM support**: Works with pacman, apt, dnf, zypper
- **Interactive selection**: Choose version interactively or specify directly

## Commands

`sigmaos-downgrade` — Package downgrade tool.

- `downgrade/restore/list`

## What's next

- Declared next milestone: Integration with sigmaos-pm dispatcher
- Regression-watch: keep parity audits green, respond to fleet issues, and document behavior changes in `wiki/`.
- Agent entry points: `AGENTS.md` (rules), `STATUS.md` (current state + fleet connections), `COMPONENT.toml` (contract), `wiki/` (full docs).

## See Also

- [SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS) — fleet connector & registry
- [SigmaOS-meta](https://github.com/AaryanSinghChauhan09/SigmaOS-meta) — fleet status & agent guide
- [SigmaOS-ISO](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO) — bootable images + installers
- [SigmaOS-pacman](https://github.com/AaryanSinghChauhan09/SigmaOS-pacman) — Universal Pacman wrapper for SigmaOS. Delegates to the system's pacman while tracking installs in the SigmaOS solver DB. Supports install, remove, and search actions. Generates /etc/pacman.d/sigmaos.conf with core/extra mirrors if needed.
