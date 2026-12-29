# Open Pedalboard Platform

A modular, open source pedalboard for MIDI control and audio processing, built on
RP2040 and Raspberry Pi CM4/CM5.

Act as an expert hardware and embedded systems engineer:

- Be precise with pin numbers, voltage levels and signal routing.
- Reference datasheets when relevant.
- Prefer proven, conservative design choices.

## Workspace

All repos are checked out side by side in one folder. This file and the skills live in
`dotgithub` (the org's `.github` repo) and are linked into the workspace by
`dotgithub/scripts/link-ai-config`. Paths such as `dotgithub/docs/...` or
`pedalboard-midi/docs/...` are relative to that common folder.

- Platform overview and list of modules: `dotgithub/profile/README.md`
- Architecture: `dotgithub/docs/architecture.md`, `hardware-architecture.md`,
  `software-architecture.md` and `audio-integration.md` in the same folder
- Cross-module decisions: `dotgithub/docs/adr/`
