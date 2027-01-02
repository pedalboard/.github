# Open Pedalboard Hardware and Software Platform

<img src="../img/pedalboard-logo-large.png" alt="Logo" width="600"/>

An open source MIDI foot controller and guitar processor — neural amp
modeling, effects, and looper control. Boards, case, firmware and software are
all open: build it, understand it, repair it and change it.

## What It Does

One board controls your entire setup: neural amp modeling, multi-effect
processing, looper control, expression pedal routing — all from a single flat
pedalboard. Define your setlist as code, and every song gets its own button
layout, amp tone, and effects chain.

**Live on stage**: step through your setlist with preset next/prev, see active
effects at a glance via color-coded LED rings, switch amp models instantly with
your feet — all with zero boot delay on the MIDI side and <3ms audio latency.

**In the studio**: spin encoders to scroll presets and tweak parameters between
takes, design your tone in the browser via MOD UI, hands-free editing without
reaching for a mouse.

## Open From the Board to the Sound

- **It's yours.** Schematics, board layouts, case drawings and source code are public. You can build everything yourself, in any quantity, and you may sell what you build.
- **It can be repaired.** Common parts and full schematics, so a broken part doesn't end the life of your pedalboard.
- **It keeps working.** No account, no cloud, no activation. Your setlists are text files that belong to you.
- **It can be changed.** Add a button action, a board or another audio engine. The MIDI controller also works on its own.
- **It's certified.** The [main board](https://certification.oshwa.org/ch000023.html) and the [LED ring](https://certification.oshwa.org/ch000019.html) are certified open source hardware (OSHWA).
- **Decisions are public, too.** The [architecture decisions](https://github.com/pedalboard/.github/tree/main/docs/adr) explain why things are built the way they are.

Boards and case are licensed under [CERN-OHL-P-2.0](https://ohwr.org/cernohl) (sound card: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)), programs under GPL-3.0, libraries under MIT or Apache-2.0, and the build guide under CC BY-SA 4.0. One exception for now: the six amp models in the OS package are free to use, but [may not be sold](https://github.com/pedalboard/pedalboard-os/blob/main/audio/models/README.md). They will be replaced. Everything builds on [great open source projects](#audio-stack).

## Key Features

- **6 foot buttons** — momentary, toggle, radio group, long-press, multi-action sequences with LED feedback
- **12-LED RGB rings** per button — spatial patterns (fill, dots, single) + animations (pulse, blink, rotate) synced to BPM
- **2 rotary encoders** — preset scrolling, parameter control, tap tempo
- **2 expression pedal inputs** — continuous real-time control (wah, volume, plugin parameters)
- **2 OLED displays** — button labels, encoder overlays, BPM display
- **DIN + USB MIDI** — control any MIDI gear, bidirectional
- **MIDI Clock + Tap Tempo** — sync tempo with loopers and delay pedals
- **32 presets** with per-preset defaults, state recall across power cycles (first 9 presets)
- **Neural amp modeling** — AIDA-X on CM5, 1.3ms latency, 3.4% CPU per model
- **Instant tone switching** — all amp models pre-loaded, switch between clean/crunch/lead with zero audio gap
- **Per-scene expression pedals** — same pedal controls volume in clean, gain in lead — reassigns automatically per tone
- **LV2 plugin ecosystem** — hundreds of open source effects (reverb, delay, chorus, EQ)
- **MOD UI** — drag-and-drop plugin routing in the browser
- **30mm flat case** — sits under your foot, not on top of your pedalboard

## Design Goals

- Modular: MIDI-only controller (~€100) or combined MIDI + audio (~€200)
- Independent MIDI controller with instant startup — audio issues don't affect MIDI
- Maker friendly: common components, existing modules
- Configuration as code — YAML setlists, version-controlled, diffable
- Built for live performance and studio use
- No vendor lock-in: free software and open formats

## Discussion

Please join us on the [community Discord server](https://discord.gg/ncyKyryHAc).

## Architecture

The hardware architecture is modular. Two independent processors handle MIDI and audio processing, connected over USB-MIDI.

![Architecture Overview](https://raw.githubusercontent.com/pedalboard/.github/refs/heads/main/docs/architecture.drawio.svg)

### Hardware Components

| Component                                                                | Description                                                          | Image |
|--------------------------------------------------------------------------|----------------------------------------------------------------------|-------|
| [Main Board](https://pedalboard.github.io/pedalboard-hw/latest/)        | CM5 carrier, RP-2040 MIDI controller, 6 buttons, 2 encoders         | <img src="https://pedalboard.github.io/pedalboard-hw/latest/3D/pedalboard-hw-3D_blender_1_top.png" alt="Main Board" width="200"> |
| [Display Board](https://pedalboard.github.io/pedalboard-display/latest/)| 8 RGB LED rings + 2 OLED display ports                               | <img src="https://pedalboard.github.io/pedalboard-display/latest/3D/pedalboard-display-3D_blender_1_top.png" alt="Display Board" width="200"> |
| [Sound Card](https://pedalboard.github.io/pedalboard-soundcard/latest/) | I²S audio codec HAT — PCM1863 ADC (106dB SNR) + PCM5242 DAC (112dB) | <img src="https://pedalboard.github.io/pedalboard-soundcard/latest/3D/pedalboard-soundcard-3D_blender_1_top.png" alt="Sound Card" width="200"> |
| [Mechanical Parts](https://github.com/pedalboard/pedalboard-case)       | CNC aluminum case, plexiglass flush-mount parts, drill templates      | <img src="https://raw.githubusercontent.com/pedalboard/pedalboard-case/main/generated/led-ring-flush.png" alt="LED Ring" width="200"> |

### Software

| Component | Description |
|-----------|-------------|
| [MIDI Firmware](https://github.com/pedalboard/pedalboard-midi) | RP-2040 firmware (Rust/RTIC) — buttons, LEDs, encoders, MIDI, display |
| [Simulator](https://github.com/pedalboard/pedalboard-sim) | Virtual pedalboard (TUI + Web UI) — develop and test without hardware |
| [CLI](https://github.com/pedalboard/pedalboard-cli) | Configuration tool — YAML setlists → device upload |
| [Bridge](https://github.com/pedalboard/pedalboard-bridge) | MIDI routing + audio tone switching + expression pedal control |
| [OS](https://github.com/pedalboard/pedalboard-os) | System config — Debian + JACK + mod-host auto-start |
| [Controller](https://github.com/pedalboard/midi-controller) | MIDI controller engine — input processing, LED rendering, preset state, PE framing |
| [Config](https://github.com/pedalboard/pedalboard-config) | Shared library — YAML schema, validation, ADR-005 compiler |
| [LED Ring](https://github.com/pedalboard/led-ring) | Shared library — LED pattern rendering (fill, dots, pulse, rotate) |
| [Software Architecture](https://github.com/pedalboard/.github/blob/main/docs/software-architecture.md) | System overview, task structure, PE data flow |

### Audio Stack

| Layer | Component | License |
|-------|-----------|---------|
| Audio host | [mod-host](https://github.com/mod-audio/mod-host) | GPL |
| Amp modeling | [AIDA-X](https://github.com/AidaDSP/AIDA-X) (RTNeural) | GPL / BSD |
| Plugin UI | [MOD UI](https://github.com/mod-audio/mod-ui) | AGPL |
| Effects | LV2 plugins (Calf, x42, DPF, ...) | GPL |
| Models | [Community captures](https://tonehunt.org) | CC |
| Audio framework | JACK / PipeWire | GPL / MIT |

Thanks to everyone who makes these projects. mod-host and MOD UI are made by
[MOD Audio](https://mod.audio). Open Pedalboard is an independent project, not affiliated with or
endorsed by MOD Audio or any other maker named here.

### Assembly

Want to build one? Follow the [build guide for Kit v1](https://pedalboard.github.io/pedalboard-build-guide/) (draft).

| top view                  | rear view                   |
|---------------------------|-----------------------------|
| ![top](../img/v4-top.png) | ![rear](../img/v4-rear.png) |

## Open Source Tools

- [KiCad](https://www.kicad.org) — PCB design
- [OpenSCAD](https://openscad.org/) — 3D printable parts
- [LumenPnP](https://www.opulo.io/) — PCB assembly
- [Rust](https://www.rust-lang.org/) — MIDI controller firmware
- [JACK](https://jackaudio.org/) — pro audio routing
- [mod-host](https://github.com/mod-audio/mod-host) — headless LV2 plugin host
- [AIDA-X](https://github.com/AidaDSP/AIDA-X) — neural amp modeling
