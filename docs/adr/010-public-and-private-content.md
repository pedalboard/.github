# ADR: A Small Public Setup, Private Content on Top

## Status

Accepted (2027-01-02)

## Context

The pedalboard is used in two ways:

- **Private**: one musician's own rig, presets and amp models.
- **Public**: packages that anyone can download, and later kits that are sold.

Both use the same files today. The public package `pedalboard-os` contains a personal rig and
six amp models. Their licenses were checked on 2027-01-02.

The public setup is also more complicated than most people need. It installs about 240 plugins,
AIDA-X and MOD UI, which is built on the device. The default rig has three amps and a mixer that
cancels the dry signal of the bypassed ones. The public example presets contain the setup of one
musician's own devices.

### What the licenses allow

Selling needs more rights than publishing for free. This is our reading, not legal advice.

| Content | License | Publish for free | Sell in a kit |
|---|---|---|---|
| Our software, mod-host, JACK | GPL, LGPL and others | yes | yes, with the source code |
| MOD UI | AGPL-3.0 | yes | yes, with the source code |
| Guitarix, Calf and x42 plugins (from Debian) | GPL, LGPL and others | yes | yes, with the source code |
| Six TW40 amp models in `pedalboard-os` | CC BY-NC-ND 4.0, by deer ink studios | yes: unchanged, with credit and a link to the license | **no** |
| AIDA-X (from KXStudio) | GPL-3.0-or-later, but contains a TW40 model and a speaker cabinet | see below | **unclear** |
| Plugin graphics of `mod-lv2-data` | none stated | **no** | **no** |

- **TW40 models:** the license is stated in each file, but the package doesn't mention it. The
  credit is missing.
- **AIDA-X:** the program contains the model "California Clean", also marked CC BY-NC-ND 4.0. No
  license is stated for the cabinet. This is discussed in
  [AIDA-X#50](https://github.com/AidaDSP/AIDA-X/issues/50), without a result so far. Our package
  doesn't contain AIDA-X. `make deps` downloads it from KXStudio.
- **Plugin graphics:** not in our package either. `make deps` downloads them.

## Decision

### One software, two kinds of content

There is no private version of the software. Private content is added on top of the public
packages.

| | Public | Private |
|---|---|---|
| Content | Software, settings, a simple default rig | Own rig, amp models, presets, MOD UI pedalboards |
| Allowed | Only what may also be sold | Everything the owner may use |
| Place | Public repositories and their packages | A private repository |
| On the device | Files of the packages | Only files that no package owns |

### Rules for public content

- Every file from others has a known license that allows passing it on **and** selling it, such
  as GPL, MIT, CC0, CC BY or CC BY-SA. Not allowed: "NC" licenses, and files without a license.
- The repository names the author, source and license of each of these files.
- CI checks this, so that a file without an allowed license can't be merged.
- A link or a download by the user is fine, but the user has to see the license.

### A small core, the rest is optional

| | Content | Installed with |
|---|---|---|
| Core | JACK, mod-host, bridge, Guitarix, Calf, default rig | one command |
| Studio | MOD UI | `make studio` |
| Amp models | AIDA-X, for own models | `make aida-x` |

The plugin graphics are removed from the installation. They have no license, and the installation
also replaces plugin descriptions from Debian with other versions.

### The default rig needs no amp model

It has one amp and one speaker cabinet of Guitarix (`gx_amp`, `gx_cabinet`) and one reverb. Clean,
Crunch and Lead are settings of the same amp. All plugins are free software, packaged by Debian.

The sound will be simpler than today. The default rig has to show that everything works, it
doesn't have to be the best sound.

### One starter preset file

The public examples in `pedalboard-cli` become one short file with two presets:

1. **Rig**: Clean, Crunch, Lead, reverb and volume for the default rig.
2. **MIDI**: plain MIDI messages, for the controller without a compute module.

Files that exist only for tests move to the tests. Presets for someone's own devices are private.

### Private content never depends on a package

- A setting in `/etc/pedalboard/env` selects the rig file. Without it, the default rig is used.
- Amp models are in `/var/lib/pedalboard/user-files`, where MOD UI finds them too
  ([pedalboard-os#31](https://github.com/pedalboard/pedalboard-os/pull/31)).
- The private repository copies the files from and to the devices. It is also the backup of the
  sounds.

### Test the public version without private content

- In CI: install the packages in a clean container and check that all files of the default rig
  are there.
- On the device, before a release for kits: start with the default rig, without private content
  and without AIDA-X.

## Alternatives

- **Two versions of the package**: both would have to be built and tested, and the private one is
  the one that gets used. Errors in the public one would stay unnoticed.
- **Ask deer ink studios for permission**: worth a try, but the rules are needed anyway. The
  permission would have to cover everyone who passes on the package.
- **Only add the missing credit**: enough as long as nothing is sold, but not for kits.
- **Free amp models for AIDA-X**: models under the GPL exist, for example in the
  [GuitarML ToneLibrary](https://github.com/GuitarML/ToneLibrary). They use another file format,
  and AIDA-X itself would still be unclear. Possible later.

## Consequences

- **Pro**: Kits can be sold without amp models of unclear status.
- **Pro**: The public setup is installed faster and has fewer parts that can fail.
- **Pro**: The private setup has a backup and is quickly restored on a new system.
- **Pro**: The software that others get is the software used on stage.
- **Con**: The default sound gets simpler.
- **Con**: Whoever wants today's setup has to install the options and add models.
- **Con**: The default rig needs its own test, because it is not the one that is played.
- **Con**: The TW40 models stay in the Git history of `pedalboard-os`. Publishing them for free is
  allowed, so the history isn't rewritten.

## Risk during the change

The rig file and the models are configuration files of the package. The rig on the CM5 prototype
is the same as in the package, so an update **would replace it with the new default rig**. The
private content has to be on the device, and selected, before that update.

## To be tested

- How the Guitarix amp and cabinet sound, and how much CPU time they need.
- Whether saved MOD UI pedalboards still find their amp models after the change.

## Still to be checked

- The source code for a kit: how to offer it for all installed packages.
- The Raspberry Pi firmware, and the libraries used by our own plugin `loudness-meter.lv2`.
- The rights to the 3D models and the sound card
  ([pedalboard-assembly#2](https://github.com/pedalboard/pedalboard-assembly/issues/2)).

## Implementation

1. ~~pedalboard-os: add the missing credit and license of the TW40 models.~~ Done
   ([pedalboard-os#32](https://github.com/pedalboard/pedalboard-os/pull/32)).
2. ~~Create the private repository with the rig, the models, the presets and the MOD UI
   pedalboards.~~ Done. Still missing there: the presets for own devices from `pedalboard-cli`.
3. ~~pedalboard-os: setting for the rig file.~~ Done ([pedalboard-os#33](https://github.com/pedalboard/pedalboard-os/pull/33)). The prototype
   runs the public rig, so that we test what others get.
4. ~~pedalboard-os: new default rig. Remove the TW40 models.~~ Done
   ([pedalboard-os#35](https://github.com/pedalboard/pedalboard-os/pull/35),
   [pedalboard-os#37](https://github.com/pedalboard/pedalboard-os/pull/37)).
5. ~~pedalboard-os: split the installation into core, `make studio` and `make aida-x`. Remove the
   plugin graphics, `make curate` and a MOD UI favorite that isn't installed.~~ Done
   ([pedalboard-os#34](https://github.com/pedalboard/pedalboard-os/pull/34),
   [pedalboard-os#38](https://github.com/pedalboard/pedalboard-os/pull/38)). Still there:
   `audio-patches.json`, used by the development containers.
6. pedalboard-cli: starter presets. Move the test files and the private presets.
7. pedalboard-os: license check and test of the default rig in CI.
