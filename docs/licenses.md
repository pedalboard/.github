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
| Boards, footprints, 3D models | CERN-OHL-P-2.0, CC0, MIT | CC BY 4.0 | CERN-OHL-W or -S, CC BY-SA, GPL | NC |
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
| Boards | CERN-OHL-P-2.0 |
| Documentation | CC BY-SA 4.0 |

Every repository needs a license file. New repositories follow this table.

## Good to know

- **Private content:** things you may only use yourself belong in your own private repository,
  never in a public one, not even for a short time: the git history keeps them.
- **Selling devices:** whoever passes on GPL programs must also offer their source code, in
  exactly the version delivered.
- **Names:** a license for a file doesn't cover trademarks. Don't name our sounds after brands.

This guide is no legal advice. Before selling a kit, have the complete list checked.
