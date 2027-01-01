# ADR: Gig Mode Is Safe to Switch Off, the Mode Is Remembered

## Status

Proposed (2027-01-01)

## Context

On stage the pedalboard is switched off by cutting its power. If something is being written
to the disk at that moment, files or the file system can be damaged, and the pedalboard may
not start at the next gig.

Today the disk is writable in both modes. The pedalboard also doesn't remember its mode: it
always starts in studio mode.

State of the CM5 (checked on 2027-01-01):

- One ext4 root partition and the boot partition (vfat), both mounted writable. No swap.
- In studio mode, the only files open for writing on the root partition belong to the system
  log.
- It boots in under 4 seconds.

## Decision

**In gig mode the disk is read-only, so the power can be cut at any time. The pedalboard
starts in the mode it was last used in.**

### Remembering the mode

The mode is stored as systemd's default target: `pedalboard-gig.target` or
`pedalboard-dev.target`. It is only changed while the disk is writable, so it needs no
separate partition.

### Switching

| Step | Enter gig mode | Return to studio mode |
|---|---|---|
| 1 | Store gig as the start mode | Make the disk writable |
| 2 | Stop the other services | Store studio as the start mode |
| 3 | Keep the system log in memory | Start the other services |
| 4 | Write everything to disk, then make it read-only | |

Both partitions become read-only. Switching needs no reboot.

The controller shows gig mode as ready only after step 4. If the disk can't be made
read-only, gig mode still works, but the controller shows that cutting the power isn't safe.

### Starting in gig mode

The disk stays read-only from the start. Folders that programs need to write to, such as
`/tmp` and `/var/log`, are kept in memory. The bridge writes its presets for the amp models
to `/tmp`.

### The bridge tells the controller the mode

The firmware assumes studio mode after power-on. If the pedalboard starts in gig mode, the
first A+F would send "enter gig" again instead of returning to studio mode. The bridge
therefore reads the mode from systemd when it starts and sends it to the controller.

## Alternatives

- **Overlay file system (`raspi-config`)**: the disk is read-only and all changes go to
  memory. Proven on the Raspberry Pi, and programs don't notice it, but every mode change
  needs a reboot. This is the fallback if switching at runtime isn't reliable.
- **Separate data partition**: protects the system in studio mode too, but existing devices
  would have to be partitioned again.
- **Hardware that keeps the power on until shutdown is complete**: protects both modes, but
  needs a change to the boards.

## Consequences

- **Pro**: The power can be cut at any time in gig mode.
- **Pro**: A pedalboard used live starts in gig mode, ready to play and with the same sound.
- **Con**: Studio mode isn't protected and still needs a proper shutdown.
- **Con**: The power must not be cut until the switch to gig mode is complete.
- **Con**: The system log of a gig is lost at power-off.
- **Con**: After a start in gig mode there is no WiFi or SSH until the mode is switched.

## To be tested

- Whether the disk can be made read-only reliably while audio is running, without xruns.
- Whether the CM5 starts cleanly in `pedalboard-gig.target` with a read-only disk.
- Repeated power cuts in gig mode, followed by a file system check.

## Implementation

After the bridge changes from [ADR 007](007-one-owner-for-mod-host.md):

1. pedalboard-os: read-only disk and folders in memory for gig mode, and the scripts that
   switch the disk.
2. pedalboard-bridge: store the mode, switch the disk, and send the mode to the controller.
3. pedalboard-midi: accept the mode from the bridge and show when it is safe to cut the power.
