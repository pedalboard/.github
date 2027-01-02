# Choosing and Checking Licenses

Check the license **before** you add anything made by others: code, libraries, plugins, amp models,
cabinet recordings, sounds, graphics, fonts, symbols and footprints, 3D models, texts.

Our goals decide what fits ([ADR 010](adr/010-public-and-private-content.md)):

- Everybody may use, change and pass on the platform.
- Everything public may also be **sold**, e.g. preinstalled in a kit.
- Our libraries can be used in other projects, including closed ones.

## What to choose

If several options do the job, take the one furthest to the left.

| What | Prefer | Fine | Ask first | Never |
|---|---|---|---|---|
| Library in our MIT/Apache crates (`midi-controller`) | MIT, Apache-2.0, BSD, ISC, Zlib, Unicode-3.0 | MPL-2.0 | LGPL | GPL, AGPL |
| Library in our GPL-3.0 programs | MIT, Apache-2.0, BSD, ISC, Zlib, Unicode-3.0 | MPL-2.0, LGPL, GPL-3.0, GPL-2.0-**or-later** | AGPL-3.0 | GPL-2.0-**only** |
| Separate program or plugin | From Debian `main`: any license | Others: MIT, Apache-2.0, BSD, LGPL, GPL | AGPL, other free licenses | Free of charge, but not open source |
| Boards, footprints, 3D models | CERN-OHL-P-2.0, CC0, MIT, KiCad library | CC BY 4.0 | CERN-OHL-W or -S, CC BY-SA, GPL | NC |
| Sounds, amp models, cabinets, graphics, texts | CC0, CC BY 4.0 | CC BY-SA 4.0 | ND | NC |
| Fonts | OFL-1.1 | CC0, Apache-2.0 | | Only free for private use |

**No license means no permission**, even if the file can be downloaded freely. "Royalty free" and
"free to use" aren't licenses either: read the terms, or ask the author.

Why some are in the last two columns:

- **NC** (non-commercial) doesn't allow selling.
- **ND** (no derivatives) doesn't allow passing on a changed version, e.g. a tuned amp model.
- **GPL-2.0-only** can't be combined with GPL-3.0 in one program. As a separate program it is fine.
- **AGPL** requires offering the source code to users over the network, too. MOD UI is the
  existing exception: a separate, optional program.
- **CERN-OHL-S and CC BY-SA** require the same license for changed versions. Our boards are
  licensed more freely.
  Exception: the [KiCad library](https://www.kicad.org/libraries/license/) is CC BY-SA, but free to
  use in any design. Copies of its files in a repository keep that license and name the source.
- **Data sheets** belong to the manufacturers. Link to them instead of publishing copies.

## How to check

1. **Find the license of exactly this file and version.** Look at the file itself (header,
   metadata), then at the license file of the project. A website can be wrong or outdated.
2. **Look inside.** An open source program can contain content with another license. AIDA-X is
   GPL, but one of its built-in amp models is NC.
3. **Look at what it brings along**, such as the dependencies of a library.
4. **Compare with the table.** "Ask first" means: describe it in an issue or the pull request,
   and wait for a decision.
5. **Unclear? Leave it out**, and ask the author.

## What to write down

- In the pull request: what was added, its license, and where you found it.
- For each file copied into a repository: author, source, license and changes. Use
  `debian/copyright` if the repository builds a package, otherwise a `README.md` next to the file.
- Keep the license notes inside the files.
- Libraries loaded by a package manager need no entry, their own files name the license.

## Our own work

| What | License |
|---|---|
| Programs | GPL-3.0 |
| Libraries | MIT or Apache-2.0 |
| Boards | CERN-OHL-P-2.0, sound card CC BY-SA 4.0 |
| Documentation | CC BY-SA 4.0 |

Every repository needs a license file. New repositories follow this table.

The sound card must keep CC BY-SA 4.0: its schematics are based on
[ZynADAC](https://github.com/zynthian/zynthian-hw/tree/master/ZynADAC), which has this license. So
don't copy its schematics into other boards. Its README is a good example of a complete credit.

## Names, logos and the MOD project

A license for a program or file doesn't include the name and the logo of its maker.

- **Names:** mention others only to say what we use or work with, e.g. "uses mod-host by MOD
  Audio". Don't name our products or sounds after them, and don't advertise against them. A
  package with an unmodified program of others may say so, such as `pedalboard-mod-host`.
- **Logos:** never use the logo of others for our project.

We use mod-host and MOD UI by [MOD Audio](https://mod.audio), who also sell devices. So be
especially careful there:

- The MOD logo is a [registered trademark](https://github.com/mod-audio/mod-ui/blob/master/TRADEMARKS.md)
  and not covered by the license of MOD UI.
- MOD UI isn't part of our packages or kits. Users install it themselves from MOD's repository. It
  contains the logo, and at least one font with terms that don't allow passing it on.
- The plugin graphics in `mod-lv2-data` have [no license](https://github.com/mod-audio/mod-lv2-data/issues/3).
  Don't copy them.
- mod-host is packaged unmodified, marked as unofficial, with its source code in the same release.
- Offer improvements to their projects instead of keeping own versions.

## Good to know

- **Private content:** things you may only use yourself belong in your own private repository,
  never in a public one, not even for a short time: the git history keeps them.
- **Selling devices:** whoever passes on GPL programs must also offer their source code, in
  exactly the version delivered.

This guide is no legal advice. Before selling a kit, have the complete list checked.
