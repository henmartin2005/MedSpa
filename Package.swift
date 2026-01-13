// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MedSpa",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "Core", targets: ["Core"]),
        .library(name: "Networking", targets: ["Networking"]),
        .library(name: "Auth", targets: ["Auth"]),
        .library(name: "Booking", targets: ["Booking"]),
        .library(name: "Payments", targets: ["Payments"]),
        .library(name: "Memberships", targets: ["Memberships"]),
        .library(name: "Notifications", targets: ["Notifications"]),
        .library(name: "Profile", targets: ["Profile"]),
        .library(name: "BeforeAfter", targets: ["BeforeAfter"]),
        .library(name: "Referrals", targets: ["Referrals"]),
        .library(name: "Chat", targets: ["Chat"]),
        .library(name: "AdminClinic", targets: ["AdminClinic"]),
        .library(name: "MedSpaApp", targets: ["MedSpaApp"])
    ],
    targets: [
        .target(name: "Core"),
        .target(name: "Networking", dependencies: ["Core"]),
        .target(name: "Auth", dependencies: ["Core", "Networking"]),
        .target(name: "Booking", dependencies: ["Core", "Networking"]),
        .target(name: "Payments", dependencies: ["Core", "Networking"]),
        .target(name: "Memberships", dependencies: ["Core", "Networking"]),
        .target(name: "Notifications", dependencies: ["Core", "Networking"]),
        .target(name: "Profile", dependencies: ["Core", "Networking", "Auth"]),
        .target(name: "BeforeAfter", dependencies: ["Core", "Networking"]),
        .target(name: "Referrals", dependencies: ["Core", "Networking"]),
        .target(name: "Chat", dependencies: ["Core", "Networking"]),
        .target(name: "AdminClinic", dependencies: ["Core", "Networking"]),
        .target(name: "MedSpaApp", dependencies: [
            "Core",
            "Auth",
            "Booking",
            "Payments",
            "Memberships",
            "Notifications",
            "Profile",
            "BeforeAfter",
            "Referrals",
            "Chat"
        ]),
        .testTarget(name: "CoreTests", dependencies: ["Core"]),
        .testTarget(name: "NetworkingTests", dependencies: ["Networking"]),
        .testTarget(name: "AuthTests", dependencies: ["Auth"]),
        .testTarget(name: "BookingTests", dependencies: ["Booking"])
    ]
)
