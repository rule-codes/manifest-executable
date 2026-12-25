public import File_System
public import Manifest
public import Package
public import Package_Manager_Model
import Product_Macro

extension Manifest.Executable {

    @Memberwise
    public struct Configuration: Swift.Sendable {

        public let root: File.Path

        public let source: File.Path

        public let evalRoot: File.Path

        public let name: Swift.String

        public let dependencies: [Package.Dependency]

        public let platforms: [Swift.String]

        public let swiftLanguageModes: [Swift.String]

        @Default(nil)
        public let ecosystemSettings: [Swift.String]?

        @Default([])
        public let arguments: [Swift.String]

        @Default(nil)
        public let environment: [Swift.String: Swift.String]?

        public let toolsVersion: Version.Tools
    }
}

extension Manifest.Executable.Configuration: Swift.Equatable {}
extension Manifest.Executable.Configuration: Swift.Hashable {}
