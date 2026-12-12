#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Manifest_Executable
    import Testing

    extension Allocations {
        static let executableRoot = File.Path("/tmp/manifest-executable-allocations")

        static let executableSource = File.Path("/tmp/manifest-executable-allocations/Missing.swift")

        static let executableEval = File.Path("/tmp/manifest-executable-allocations/.eval")

        static let executableTools = Version.Tools(major: 6, minor: 4)

        static let executableConfiguration = Manifest.Executable.Configuration(
            root: Self.executableRoot,
            source: Self.executableSource,
            evalRoot: Self.executableEval,
            name: "Lint",
            dependencies: [],
            platforms: [".macOS(.v27)"],
            swiftLanguageModes: [".v6"],
            toolsVersion: Self.executableTools
        )

        @Test
        func `Configuration init`() {
            Self.record(
                "Manifest.Executable.Configuration.init(root:source:evalRoot:name:dependencies:platforms:swiftLanguageModes:ecosystemSettings:arguments:environment:toolsVersion:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Manifest.Executable.Configuration(
                        root: Self.executableRoot,
                        source: Self.executableSource,
                        evalRoot: Self.executableEval,
                        name: "Lint",
                        dependencies: [],
                        platforms: [],
                        swiftLanguageModes: [],
                        toolsVersion: Self.executableTools
                    )
                )
            }
        }

        @Test
        func `dispatch of a missing source`() {
            Self.record("Manifest.Executable.dispatch(configuration:)", expected: 45) {
                do throws(Manifest.Executable.Error) {
                    Benchmark.consume(try Manifest.Executable.dispatch(configuration: Self.executableConfiguration))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }
    }
#endif
