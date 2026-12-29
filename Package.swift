// swift-tools-version: 6.0
// MacXTMachine: the emulated NeXT machine itself — the 68040 on its bus, the board's registers
// and devices, device time, and the run loop. One target on purpose: everything an emulated
// instruction or device access touches is compiled together (see README.md).
import PackageDescription

let package = Package(
    name: "MacXTMachine",
    platforms: [.macOS(.v14)],
    products: [.library(name: "MacXTMachine", targets: ["MacXTMachine"])],
    dependencies: [
        .package(url: "https://github.com/AgentiLoop/MacXTHost.git", revision: "aee4784fbf0fb442227c51620e9cae426d3909d9"),
        .package(url: "https://github.com/AgentiLoop/MacXTChips.git", revision: "21099a9b45dc5a4ec9c67c86e97510945cb0aa22"),
        .package(url: "https://github.com/AgentiLoop/MacXTBoard.git", revision: "604755464fbd047ac40c7132e5d8779d23277393"),
        .package(url: "https://github.com/AgentiLoop/MacXTDimension.git", revision: "4c555418fd32c9a6aaaab303b054a27e0848dd03"),
        .package(url: "https://github.com/AgentiLoop/MacXTPlus.git", revision: "b7394e3abded18de4995ebdb851a7a0192920452"),
        .package(url: "https://github.com/AgentiLoop/M68K.git", revision: "813e75bc7c7df76521a80451bf67f19895c31144")
    ],
    targets: [
        .target(name: "MacXTMachine", dependencies: [
            .product(name: "M68K", package: "M68K"),
            .product(name: "EmulatorAudio", package: "MacXTHost"),
            .product(name: "EmulatorMedia", package: "MacXTHost"),
            .product(name: "GuestScreen", package: "MacXTHost"),
            .product(name: "Bt463RAMDAC", package: "MacXTChips"),
            .product(name: "Intel82077", package: "MacXTChips"),
            .product(name: "MB8795Ethernet", package: "MacXTChips"),
            .product(name: "MC68HC68T1Clock", package: "MacXTChips"),
            .product(name: "NCR53C90SCSI", package: "MacXTChips"),
            .product(name: "SCSITargetKit", package: "MacXTChips"),
            .product(name: "NeXTADB", package: "MacXTBoard"),
            .product(name: "NeXTBoardFacts", package: "MacXTBoard"),
            .product(name: "NeXTDMA", package: "MacXTBoard"),
            .product(name: "NeXTDSP", package: "MacXTBoard"),
            .product(name: "NeXTHardclock", package: "MacXTBoard"),
            .product(name: "NeXTInterfaceChip", package: "MacXTBoard"),
            .product(name: "NeXTKMS", package: "MacXTBoard"),
            .product(name: "NeXTOpticalController", package: "MacXTBoard"),
            .product(name: "NeXTPrinterInterface", package: "MacXTBoard"),
            .product(name: "NeXTSerial", package: "MacXTBoard"),
            .product(name: "NeXTTurboMemoryController", package: "MacXTBoard"),
            .product(name: "NeXTcube", package: "MacXTBoard"),
            .product(name: "NeXTstation", package: "MacXTBoard"),
            .product(name: "NeXTdimension", package: "MacXTDimension"),
            .product(name: "GuestPatches", package: "MacXTPlus"),
            .product(name: "PVBlock", package: "MacXTPlus")
        ],
        // The emulation loop touches the machine's stored properties every instruction;
        // run-time exclusivity checks there cost about 10% of emulation speed.
        swiftSettings: [.unsafeFlags(["-enforce-exclusivity=unchecked"])]),
        .testTarget(name: "MacXTMachineTests", dependencies: [
            "MacXTMachine",
            .product(name: "GuestScreen", package: "MacXTHost"),
            .product(name: "Intel82077", package: "MacXTChips"),
            .product(name: "SCSITargetKit", package: "MacXTChips"),
            .product(name: "NeXTBoardFacts", package: "MacXTBoard"),
            .product(name: "NeXTcube", package: "MacXTBoard"),
            .product(name: "NeXTstation", package: "MacXTBoard")
        ])
    ]
)
