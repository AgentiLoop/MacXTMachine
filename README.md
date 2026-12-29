# MacXTMachine

## License and attribution

**MacXT is based on Previous NeXT Emulator.** This package is part of the
MacXT project and is distributed under **GPL-2.0-or-later**; see [LICENSE](LICENSE).
Previous is by Andreas Grabher, Simon Schubiger, Gilles Fétis and its contributors.
See [Previous](https://previous.nextcommunity.net/) and its
[source](https://sourceforge.net/projects/previous/).

The separate M68K package retains its existing MIT license and is not relicensed.
Existing third-party copyright and license notices remain applicable.
No NeXT ROM or operating-system license is granted by this project.

The emulated NeXT machine layer used by MacXT: the 68k processor on its bus,
board-register integration, memory and video access, device time, and run loop.
Supports NeXTcube, NeXTcube Turbo, NeXTstation Color and NeXTstation Turbo Color,
with optional NeXTdimension integration.

## Build and test

Requires Swift 6 and macOS 14 or later. Run `swift build -c release` and
`swift test -c release` in this repository. The publication check ran 59 tests
successfully, including regression coverage for serial interrupt masking and
ROM mirroring. Opt-in benchmarks are disabled unless explicitly enabled.

## Dependencies

All dependencies resolve from pinned public GitHub revisions: M68K, MacXTHost,
MacXTChips, MacXTBoard, MacXTDimension and MacXTPlus. No sibling checkout is
required. This is a machine-integration package, not a dependency-free device
library. Its manifest records the exact revisions.

## Interface and organization

`NeXTMachine`, `MachineType`, `CPUModel`, `MachineError`, `NeXTBusError` and
`Processor.Registers` expose the machine to the app. The bus and board state
remain internal; tests use `@testable import MacXTMachine`.

The instruction and device-access paths intentionally share one target, with
runtime exclusivity checking disabled as in MacXT's embedded machine package.
Consumers should pin a revision, as the MacXT application does.

- `NeXTMachine`, `RunLoop`, `WaitLoop`: execution, reset and guest pacing.
- `NeXTBus`, `BusAccess`, `BusMemory`: RAM, ROM, video and device routing.
- `BoardRegisters`, `BoardRegisterIO`, `BusTiming`: board integration and timing.
- `HostInput`, `MachineAccess`, `RegisterAccess`: host-facing operations.
- Guest-patch adapters delegate to MacXTPlus; devices delegate to their packages.

## Provenance and licensing

Extracted from MacXT's machine layer. `LICENSE`, `NOTICE.md` and `PROVENANCE.json`
preserve copyright and source-history records. Those records describe moves and
later rewrites; they do not certify clean-room origin. `CLEANROOM_SPEC.md` is a
behavioral specification with historical limitations stated in its Status section.

Publication corrections follow MacXT_pre2's behavior: the serial controller's
interrupt bypasses the mask register, and the 128 KiB ROM repeats throughout
both initial 16 MiB windows. The compatibility comparison was bounded, not an
audit of every function. The detailed comparison remains in the MacXT repository.

Guest ROMs and operating systems, including NeXTSTEP 3.3 and OPENSTEP 4.2, are
not distributed here. Supply them separately. The GPL-2.0-or-later license covers this
package's code, not guest software or separately licensed dependencies.
