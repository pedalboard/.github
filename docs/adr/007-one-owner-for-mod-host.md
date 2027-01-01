# ADR: One Owner for mod-host, Footswitches Work in Both Modes

## Status

Proposed (2027-01-01)

## Context

The pedalboard has two modes:

- **Gig**: play live, with as little running as possible. systemd stops MOD UI, WiFi and SSH.
- **Studio**: build sounds and practise. Everything runs. The pedalboard starts in this mode.

Both the bridge and MOD UI control the plugins through mod-host, but mod-host serves only
one client at a time. Further clients wait until the first one disconnects.

The bridge used to have a design mode in which it released mod-host for MOD UI. When the
modes were reduced to gig and studio, this was lost: the bridge now keeps the connection in
both modes. In studio mode MOD UI runs but can't load plugins or finish saving
([pedalboard-bridge#27](https://github.com/pedalboard/pedalboard-bridge/issues/27)).

## Decision

**The mode decides which tools run, not how the pedalboard plays. mod-host has exactly one
owner at a time, and the footswitches change the sound whoever owns it.**

| | Gig | Studio |
|---|---|---|
| Owner of mod-host | Bridge | MOD UI |
| Sound comes from | `audio-rig.yaml` | The pedalboard open in MOD UI |
| Footswitch changes the snapshot | Bridge sets the plugins directly | Bridge asks MOD UI to load the snapshot |

### The MOD UI service decides who owns mod-host

- While `pedalboard-modui` is running or restarting, MOD UI is the owner. The bridge
  disconnects and doesn't reconnect.
- Otherwise the bridge is the owner. It connects and loads the rig.

The bridge checks the state of the service and doesn't rely on a mode it remembers. It
always starts in studio mode, so after a restart during a gig it would otherwise release
mod-host and there would be no sound. The rule also covers devices without MOD UI.

### Snapshots are matched by name

A Program Change selects a snapshot by its position in `audio-rig.yaml`. When MOD UI is the
owner, the bridge looks up the name of that snapshot in `GET /snapshot/list` and loads it
with `GET /snapshot/load?id=N`. The order in MOD UI doesn't matter. If the name doesn't
exist there, the sound stays as it is and the bridge logs a warning.

### `audio-rig.yaml` stays the source of truth

This follows [ADR 005](005-audio-first-configuration.md). Changes made in MOD UI apply in
gig mode only after they have been imported into the rig
([pedalboard-bridge#18](https://github.com/pedalboard/pedalboard-bridge/issues/18)).

## Evidence

Tested on the CM5 with a pedalboard of one reverb and three snapshots:

- MOD UI loads snapshots on a plain HTTP request, with and without a browser connected.
- The request is answered within 2-3 ms. 30 switches in a row and 10 almost at once all
  succeeded.
- mod-host reported the expected parameter and bypass values afterwards.

Not tested yet: the full rig with the AIDA-X amp models, and whether switching is free of
clicks and gaps.

## Alternatives

- **Bring back design mode**: a third mode to understand and to switch by hand. The
  footswitches don't change the sound in it.
- **Bridge as a proxy between MOD UI and mod-host**: both could be used at the same time, but
  both assume that they alone know which plugins are loaded. MOD UI removes all plugins when
  it starts.
- **Support several clients in mod-host**: same conflict, and a fork to maintain.
- **MOD UI owns mod-host in both modes**: only one path to maintain, but gig mode would depend
  on MOD UI and lose its minimal setup.

## Consequences

- **Pro**: MOD UI works in studio mode without stopping the bridge.
- **Pro**: The footswitches work in both modes.
- **Pro**: Gig mode doesn't change and doesn't depend on MOD UI.
- **Con**: The rig has to exist as a MOD UI pedalboard with the same snapshot names. Until
  there is an import, both have to be kept in sync by hand.
- **Con**: After power-on the sound comes from MOD UI, not from `audio-rig.yaml`.
- **Con**: Two ways to switch snapshots have to be tested.
- **Con**: The plugins are loaded again when the mode changes, so the sound is interrupted.

## Open questions

- **Expression pedals in studio mode**: the bridge sets plugin parameters for them, which it
  can't do while MOD UI is the owner. Either the bridge sends the values to MOD UI, or the
  pedals are assigned in MOD UI. Until this is solved they don't change the sound in studio
  mode.
- **Mode after power-on**: starting in gig mode would always give the same sound, but without
  WiFi and SSH until the mode is switched.

## Implementation

1. Bridge: follow the MOD UI service, release and take over mod-host, and switch snapshots
   through MOD UI. Release these together: with the first part alone, the footswitches would
   stop changing the sound after power-on.
2. Create the rig in MOD UI with the same snapshot names and test it with the amp models.
3. Solve the expression pedals in studio mode.
4. Import MOD UI pedalboards into the rig (pedalboard-bridge#18).
