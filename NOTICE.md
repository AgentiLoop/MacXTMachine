## License and attribution

**MacXT is based on Previous NeXT Emulator.** This package is part of the
MacXT project and is distributed under **GPL-2.0-or-later**; see [LICENSE](LICENSE).
Previous is by Andreas Grabher, Simon Schubiger, Gilles Fétis and its contributors.
See [Previous](https://previous.nextcommunity.net/) and its
[source](https://sourceforge.net/projects/previous/).

The separate M68K package retains its existing MIT license and is not relicensed.
Existing third-party copyright and license notices remain applicable.
No NeXT ROM or operating-system license is granted by this project.

# Moved source

The sources and tests of this package moved here from MacXTCore (`Packages/MacXTCore/Sources/MacXTCore/` and `Packages/MacXTCore/Tests/MacXTCoreTests/`, MacXT d81a4fd) when it was split into the machine and the app. Behaviour is unchanged. What changed: `public` on the machine's interface; `Codable` on `MachineType` and `CPUModel`, which the app used to add; `ScreenSize.swift` renamed `LargerScreen.swift`; and one new file, `MachineAccess.swift`, through which the app reads and sets what it used to reach on the bus. File names and hashes are in PROVENANCE.json. `CLEANROOM_SPEC.md` holds the machine half of the application's specification, moved from the repository's top-level `CLEANROOM_SPEC.md`. Original copyright retained in LICENSE; the current license is GPL-2.0-or-later.

# The glue registers

In December 2026 the board's glue registers in `BoardRegisters.swift` and `BoardRegisterIO.swift` were re-derived: the interrupt levels from NeXT's `m68k/intr.h`; the system control registers' bits from the tables of the ROMs' own monitor; the event counter from the ROM's code for its power-on test; the NeXTstation Color's video command from NeXT's video header; and the slot ID register, brightness, BMAP byte $34, the turbo boards' read of the Ethernet saved limit and the retrace's first time from what the guests were measured to do. Writes to the interrupt status and to the event counter, the repeats of the event counter and of brightness, and the floppy block's two "identity" bytes, none of which a guest uses, are gone. `CLEANROOM_SPEC.md` says for each rule what it rests on, and its Part 6 has the measurements. This was done by someone who had read the earlier code and a review of how it resembled an earlier emulator's counterpart, so it is not clean-room.
