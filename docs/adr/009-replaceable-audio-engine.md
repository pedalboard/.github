# ADR: The Bridge Directs, systemd Runs, the Audio Engine Is Replaceable

## Status

Proposed (2027-01-01)

## Context

The sound depends on several processes: JACK, mod-host, MOD UI and the bridge. Two questions
came up:

1. **Should the bridge control all of these processes?** Today nothing knows whether the
   whole system works. When JACK crashed, mod-host kept running without it: no sound,
   although every service was active
   ([pedalboard-os#21](https://github.com/pedalboard/pedalboard-os/pull/21)).
2. **Can we still switch back to Elk Audio OS?** The project started with Elk on a CM4, and
   it worked. We moved to Raspberry Pi OS because it was unclear whether Elk would continue.
   Elk also doesn't support the CM5
   ([pedalboard-bridge#21](https://github.com/pedalboard/pedalboard-bridge/issues/21)).
   It's still an option: the CM4 is probably fast enough for most uses, and Elk is still
   released for the Raspberry Pi 4 (1.4.0, October 2026).

The doubt about Elk is itself a reason for this decision: no audio platform we choose is
certain to continue, so none should be hard to replace.

The bridge isn't ready for another engine. Its audio code calls mod-host directly.

## Decision

### The bridge directs, systemd runs the processes

| | systemd | Bridge |
|---|---|---|
| Start, restart after a crash, real-time priority, logs | ✔ | |
| Restart processes that depend on each other | ✔ | |
| Decide which mode runs (gig or studio) | | ✔ |
| Load the rig, connect MIDI, switch snapshots | | ✔ |
| Know the state of the whole system and report it | | ✔ |

- The bridge starts no audio process itself. It asks systemd.
- If the bridge stops, the sound continues.
- The bridge keeps running when a process it needs is missing. It reports that and retries.
- The bridge reports one state for the whole system: starting, ready or error. The
  controller and all frontends show this state
  ([pedalboard-midi#112](https://github.com/pedalboard/pedalboard-midi/issues/112)).

### The audio engine is replaceable

- Only one part of the bridge knows the audio engine. The rest uses terms that fit any
  engine: load the rig, switch the snapshot, set a parameter, engine ready.
- The same applies to MIDI: only one part knows JACK.
- The controller, the protocol and the frontends don't know which engine is running.
- Nothing may require a CM5. What works only there is optional.

We don't write a general interface before there is a second engine to test it with. Until
then, new code keeps details of mod-host, MOD UI and JACK in their own modules.

## What a switch to Elk would change

Elk uses Sushi as its plugin host.

| Part | Change |
|---|---|
| Controller firmware, CLI | None |
| Rig file | Snapshots stay. Connections use the port names of mod-host and need translating. |
| Bridge: audio engine | Second implementation, for Sushi (gRPC) |
| Bridge: MIDI | Second implementation, if there is no JACK |
| Studio mode | MOD UI works only with mod-host. It needs a replacement. |
| Services and packages | Rebuilt for Elk |

Sushi also runs with JACK on a normal Linux system. It can be tried on Debian first, without
changing the operating system.

## Alternatives

- **The bridge starts and supervises all processes**: one place for everything, but the
  sound would stop with the bridge, and restarts, priorities and start order would have to
  be built again.
- **Only systemd, without an overall state**: less code, but nobody notices a process that
  runs without working.
- **Write the interface for Sushi now**: it would be designed without knowing what Sushi
  needs.

## Consequences

- **Pro**: The sound doesn't depend on the bridge, also during its updates.
- **Pro**: Errors become visible on the controller.
- **Pro**: Changing the engine affects the bridge and the operating system, not the
  controller.
- **Con**: The state is spread over systemd and the bridge. The bridge has to ask systemd.
- **Con**: Features that only mod-host or MOD UI offer make a switch harder. ADR 007 is an
  example: studio mode depends on MOD UI.

## To be tested

- CPU load and dropouts of the full rig on a CM4. So far only the CM5 was measured: 3.4% CPU
  for one amp model at 64 frames and 48 kHz.
- Whether the current Elk release runs on a CM4 with our current sound card. An earlier
  release worked on a CM4.
- Whether Sushi on Debian runs the rig, including loading the amp models into AIDA-X.

## Implementation

1. pedalboard-bridge: report the overall state.
2. pedalboard-bridge: restart a process through systemd if it runs but doesn't respond.
3. Measure the full rig on a CM4.
4. Try Sushi with JACK on Debian. Define the engine interface only if that works.
