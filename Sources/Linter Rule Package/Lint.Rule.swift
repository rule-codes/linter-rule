public import Lint

extension Lint.Rule {

    /// One package identity spelled with two locations in a root package's resolved closure.
    ///
    /// Reads the `Package.resolved` beside a root `Package.swift`, and the manifests SwiftPM checked
    /// out for its pins under `.build/checkouts`. Every `.package(url:)` in the root and in those
    /// checkouts whose identity is pinned must canonicalise to the pin's location. Unpinned
    /// identities are never loaded, so they are not checked; nor is a checkout's spelling of a package that
    /// none of its products' targets uses with the traits the graph asks of it on. The rule sees only what is on disk: a
    /// package without `Package.resolved` or checkouts contributes nothing, and an Xcode workspace's
    /// own resolution (`xcshareddata/swiftpm`, DerivedData checkouts) is not read.
    public static let `conflicting dependency url` = Lint.Rule(
        id: "conflicting dependency url",

        default: .warning,
        controls: [
            .init(
                id: "conflicting dependency url absent resolution",
                source: """
                    import PackageDescription

                    let package = Package(
                        name: "Fixture",
                        dependencies: [
                            .package(url: "https://github.com/rule-codes/interface", branch: "main")
                        ]
                    )
                    """,
                path: "/Controls/ConflictingDependencyURL/Package.swift",
                expectation: .clean
            )
        ],
        observe: Lint.Rule.measured { source, severity in
            Lint.Rule.Package.conflicts(source: source, severity: severity)
        }
    )
}
