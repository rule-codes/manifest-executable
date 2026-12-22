public import File_System
public import Manifest

extension Manifest.Executable {

    public enum Error: Swift.Error {

        case readFailed(path: File.Path, description: Swift.String)

        case materializationFailed(reason: Swift.String)

        case spawnFailed(consumerPackageRoot: File.Path, description: Swift.String)
    }
}

extension Manifest.Executable.Error: Swift.Equatable {}
extension Manifest.Executable.Error: Swift.Hashable {}
