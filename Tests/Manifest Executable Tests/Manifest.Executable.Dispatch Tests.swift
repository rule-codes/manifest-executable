import File_System
import File_System_Test_Support
import Package_Manager_Model
import Standard_Library_Extensions_Test_Support
import Testing

@testable import Manifest_Executable

#if !os(Windows)

    extension `Manifest.Executable Tests`.Test {
        @Suite struct `Dispatch` {}
    }

    extension `Manifest.Executable Tests`.Test.`Dispatch` {
        @Test(.hang)
        func `dispatch builds the consumer's source, hands it the arguments and returns its exit status`() throws {
            let configuration = try Self.consumer(
                "exit-status",
                source: """
                    #if canImport(Darwin)
                        import Darwin
                    #else
                        import Glibc
                    #endif

                    exit(Int32(CommandLine.arguments.count) + 4)

                    """,
                arguments: ["first", "second"]
            )

            let status = try Manifest.Executable.dispatch(configuration: configuration)

            #expect(status == 7)
        }

        @Test
        func `a consumer without its source fails to be read`() throws {
            let configuration = try Self.consumer("no-source", source: nil)

            #expect {
                try Manifest.Executable.Materializer.materialize(configuration: configuration)
            } throws: { error in
                guard case Manifest.Executable.Error.readFailed = error else { return false }
                return true
            }
        }

        @Test(.hang)
        func `the manifest and the consumer's source are written into the evaluation root`() throws {
            let source = "print(\"é\")\n"
            try File.Directory.temporary { folder in
                let configuration = Self.configuration(root: folder.path, evalRoot: folder.path / "eval")
                try File(configuration.source).write.atomic(source)

                try Manifest.Executable.Materializer.materialize(configuration: configuration)

                let manifest = try File(configuration.evalRoot / "Package.swift").read.bytes()
                let expected = try Manifest.Executable.Materializer.renderPackageSwift(configuration: configuration)
                #expect(manifest.map(\.bitPattern) == Array(expected.utf8))
                let main = try File(configuration.evalRoot / "Sources" / "Consumer" / "main.swift").read.bytes()
                #expect(main.map(\.bitPattern) == Array(source.utf8))
            }
        }

        @Test
        func `dispatch runs nothing for a consumer that cannot be written`() throws {
            let configuration = try Self.consumer("no-source-to-run", source: nil)

            #expect {
                try Manifest.Executable.dispatch(configuration: configuration)
            } throws: { error in
                guard case Manifest.Executable.Error.readFailed(let path, _) = error else { return false }
                return path == configuration.source
            }
        }

        @Test
        func `a program that the system does not start fails to be spawned`() throws {
            let long = Swift.String(repeating: "a", count: 4_000_000)
            let configuration = try Self.consumer("too-long", source: "", arguments: [long])

            #expect {
                try Manifest.Executable.dispatch(configuration: configuration)
            } throws: { error in
                guard case Manifest.Executable.Error.spawnFailed(let root, _) = error else { return false }
                return root == configuration.root
            }
        }

        @Test
        func `an evaluation root that is a file fails to be made`() throws {
            let consumer = try Self.consumer("root-is-a-file", source: "")
            let configuration = Self.configuration(root: consumer.root, evalRoot: consumer.source)

            #expect {
                try Manifest.Executable.Materializer.materialize(configuration: configuration)
            } throws: { error in
                guard case Manifest.Executable.Error.materializationFailed(let reason) = error else { return false }
                return reason.hasPrefix("create directory")
            }
        }

        @Test
        func `a manifest path that is a directory fails to be written`() throws {
            let configuration = try Self.consumer("manifest-is-a-directory", source: "")
            let taken: File.Path = configuration.evalRoot / "Package.swift"
            try File.Directory(taken / "taken").create.recursive()

            #expect {
                try Manifest.Executable.Materializer.materialize(configuration: configuration)
            } throws: { error in
                guard case Manifest.Executable.Error.materializationFailed(let reason) = error else { return false }
                return reason.hasPrefix("write")
            }
        }

        fileprivate static func consumer(
            _ name: Swift.String,
            source: Swift.String?,
            arguments: [Swift.String] = []
        ) throws -> Manifest.Executable.Configuration {
            let tests: File.Path = "/tmp/manifest-executable-tests"
            let root: File.Path
            root = try tests.appending(name)
            try File.Directory(root).create.recursive()
            let configuration = Self.configuration(root: root, evalRoot: root / "eval", arguments: arguments)
            if let source {
                try File(configuration.source).write.atomic(source)
            }
            return configuration
        }

        fileprivate static func configuration(
            root: File.Path,
            evalRoot: File.Path,
            arguments: [Swift.String] = []
        ) -> Manifest.Executable.Configuration {
            Manifest.Executable.Configuration(
                root: root,
                source: root / "Consumer.swift",
                evalRoot: evalRoot,
                name: "Consumer",
                dependencies: [],
                platforms: [".macOS(.v27)"],
                swiftLanguageModes: [".v6"],
                arguments: arguments,
                toolsVersion: Version.Tools(major: 6, minor: 4)
            )
        }
    }

#endif
