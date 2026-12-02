# manifest-executable

Use this package when a tool builds a configuration manifest as an executable and runs it. Start from `Manifest.Executable.dispatch(configuration:)`.

## Laws

- `Manifest.Executable.dispatch(configuration:)` writes `Package.swift` and `Sources/<executableName>/main.swift` under the eval root, then runs the executable with `swift run`.
- Path dependencies are written relative to the consumer's package root and rewritten for the eval root, with one `..` added for each directory the eval root sits below the consumer root. An eval root outside the consumer root leaves the paths unchanged.
- Platforms, language modes and ecosystem settings are copied into the generated `Package.swift` as Swift source text. Settings are emitted only when there is at least one.
- A registry dependency pinned to a branch or revision, and a version range that isn't a half-open range, are written into the generated `Package.swift` as a comment instead of a dependency, so the failure shows up only when SwiftPM builds it.
- `Manifest.Executable.dispatch(configuration:)` returns the child's exit code. A child ended or stopped by a signal returns the negated signal number.
