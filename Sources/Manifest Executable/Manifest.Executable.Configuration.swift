public import File_System
public import Manifest
public import Package
public import Package_Manager_Model

extension Manifest.Executable {

    public struct Configuration: Swift.Sendable {

        /// The root of the consumer's package.
        public let root: File.Path

        /// The consumer's manifest source file.
        public let source: File.Path

        public let evalRoot: File.Path

        /// The name of the executable, its target and its product.
        public let name: Swift.String

        public let dependencies: [Package.Dependency]

        public let platforms: [Swift.String]

        public let swiftLanguageModes: [Swift.String]

        public let ecosystemSettings: [Swift.String]?

        public let arguments: [Swift.String]

        public let environment: [Swift.String: Swift.String]?

        public let toolsVersion: Version.Tools

        public init(
            root: File.Path,
            source: File.Path,
            evalRoot: File.Path,
            name: Swift.String,
            dependencies: [Package.Dependency],
            platforms: [Swift.String],
            swiftLanguageModes: [Swift.String],
            ecosystemSettings: [Swift.String]? = nil,
            arguments: [Swift.String] = [],
            environment: [Swift.String: Swift.String]? = nil,
            toolsVersion: Version.Tools
        ) {
            self.root = root
            self.source = source
            self.evalRoot = evalRoot
            self.name = name
            self.dependencies = dependencies
            self.platforms = platforms
            self.swiftLanguageModes = swiftLanguageModes
            self.ecosystemSettings = ecosystemSettings
            self.arguments = arguments
            self.environment = environment
            self.toolsVersion = toolsVersion
        }
    }
}

extension Manifest.Executable.Configuration {

    @available(*, deprecated, renamed: "root")
    public var consumerPackageRoot: File.Path { root }

    @available(*, deprecated, renamed: "source")
    public var consumerSourcePath: File.Path { source }

    @available(*, deprecated, renamed: "name")
    public var executableName: Swift.String { name }

    @available(
        *,
        deprecated,
        renamed: "init(root:source:evalRoot:name:dependencies:platforms:swiftLanguageModes:ecosystemSettings:arguments:environment:toolsVersion:)"
    )
    public init(
        consumerPackageRoot: File.Path,
        consumerSourcePath: File.Path,
        evalRoot: File.Path,
        executableName: Swift.String,
        dependencies: [Package.Dependency],
        platforms: [Swift.String],
        swiftLanguageModes: [Swift.String],
        ecosystemSettings: [Swift.String]? = nil,
        arguments: [Swift.String] = [],
        environment: [Swift.String: Swift.String]? = nil,
        toolsVersion: Version.Tools
    ) {
        self.init(
            root: consumerPackageRoot,
            source: consumerSourcePath,
            evalRoot: evalRoot,
            name: executableName,
            dependencies: dependencies,
            platforms: platforms,
            swiftLanguageModes: swiftLanguageModes,
            ecosystemSettings: ecosystemSettings,
            arguments: arguments,
            environment: environment,
            toolsVersion: toolsVersion
        )
    }
}
