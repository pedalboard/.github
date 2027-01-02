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

## Licenses

Everything in the public repos may be passed on **and sold**. Before adding anything made by
others (code, library, plugin, amp model, sound, graphic, font, footprint, 3D model):

- Check the license of exactly this file or version, and of what it contains. Don't rely on memory.
- Prefer MIT, Apache-2.0 or BSD for libraries, Debian `main` for programs and plugins, and
  CC0 or CC BY for content.
- Never add anything with an NC license or without a license.
- Name the license and where you found it in the pull request. If it is unclear, leave it out
  and ask.

The full table and the steps: `dotgithub/docs/licenses.md`.
