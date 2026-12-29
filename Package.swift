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
        .package(url: "https://github.com/AgentiLoop/MacXTChips.git", revision: "9f67dbe979aed545b72bc3b1c4bc6112a1505b03"),
        .package(url: "https://github.com/AgentiLoop/MacXTBoard.git", revision: "4455442c63a04528eebebd800ecf2ae0af9b6e2f"),
        .package(url: "https://github.com/AgentiLoop/MacXTDimension.git", revision: "89126cc910b5f6627b3ba047b397c9381b7a3200"),
        .package(url: "https://github.com/AgentiLoop/MacXTPlus.git", revision: "2c072d6b9e180c68f7149f4d961e13e42e4f88b8"),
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
