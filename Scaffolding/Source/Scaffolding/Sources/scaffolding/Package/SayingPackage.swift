import Foundation

import Saying

struct Package {

  var location: URL

  var sourceDirectory: URL {
    return location.appendingPathComponent("Source")
  }
  static let constructionDirectoryName = ".Construction"
  var constructionDirectory: URL {
    return location.appendingPathComponent(Package.constructionDirectoryName)
  }
  static let productsDirectoryName = "Products"
  var productsDirectory: URL {
    return location.appendingPathComponent(Package.productsDirectoryName)
  }

  static let ignoredDirectories: Set<String> = [
    constructionDirectoryName,
    ".git",
    productsDirectoryName,
  ]
  static let ignoredFiles: Set<String> = [
    ".DS_Store",
  ]

  func modules() throws -> [Module] {
    return try FileManager.default.contentsOfDirectory(at: sourceDirectory, includingPropertiesForKeys: nil)
      .lazy.filter({ !Package.ignoredFiles.contains($0.lastPathComponent) })
      .lazy.filter({ $0.hasDirectoryPath == true })
      .lazy.filter({ url in
        return try FileManager.default.deepFileEnumeration(in: url)
          .contains(where: { $0.isSaying })
      })
      .sorted(by: { $0.lastPathComponent < $1.lastPathComponent })
      .map({ Module(directory: $0)})
  }

  func files() throws -> [URL] {
    return try FileManager.default.deepFileEnumeration(in: location)
      .lazy.filter({ url in
        var path = url.path(relativeTo: location)
        if let slash = path.firstIndex(of: "/") {
          path.removeSubrange(slash...)
        }
        return !Package.ignoredDirectories.contains(path)
      })
      .lazy.filter({ !Package.ignoredFiles.contains($0.lastPathComponent) })
      .sorted(by: { $0.path < $1.path })
  }

  func format(reportProgress: (String) -> Void) throws {
    for fileURL in try files() {
      let relativePath = fileURL.path(relativeTo: location)
      switch fileURL.sourceFormat {
      case .utf8(let gitStyle):
        switch gitStyle {
        case false:
          reportProgress("¬ \(relativePath)")
        case true:
          let file = try SayingSource(from: fileURL, packageURL: location)
          let formatted = try file.formattedGitStyleSource()
          try String(formatted).appending("\n")
            .overwriteIfDifferentThan(fileURL, baseURL: location, reportProgress: reportProgress)
        }
      }
    }
  }

  func loadModules(mode: CompilationMode) throws -> [ModuleIntermediate] {
    let sourceModules = try modules()
    // No real way to declare interdependencies yet; this hard‐codes enough to build Saying itself.
    assert(sourceModules.first?.isSayingModule == true, "Module interdepency is scrambled.")

    var builtModules: [ModuleIntermediate] = []
    var testedUses: Set<HashableSourceLocation> = []
    func getSayingModuleInCurrentState() -> ModuleIntermediate? {
      return builtModules.first
    }
    for module in sourceModules {
      builtModules.append(
        try module.build(
          mode: mode,
          moduleWideImports: getSayingModuleInCurrentState().map({ [$0] }) ?? [],
          testedUses: &testedUses,
          packageURL: location
        )
      )
    }

    return builtModules
  }

  func build(reportProgress: @escaping (String) -> Void) throws {
    try buildSwift(reportProgress: reportProgress)
  }

  func buildSwift(reportProgress: @escaping (String) -> Void) throws {
    try Swift.prepare(package: self, mode: .testing, reportProgress: reportProgress)
    try run(
      command: [
        "swift", "build",
        "--package-path", Swift.preparedDirectory(for: self).path,
      ],
      reportProgress: reportProgress
    )
  }

  func testC(reportProgress: @escaping (String) -> Void) throws {
    try C.prepare(package: self, mode: .testing, reportProgress: reportProgress)
    try run(
      command: [
        "make",
        "--directory=\(C.preparedDirectory(for: self).path)",
        "test",
      ],
      reportProgress: reportProgress
    )
  }

  func testSwift(reportProgress: @escaping (String) -> Void) throws {
    try Swift.prepare(package: self, mode: .testing, reportProgress: reportProgress)
    try run(
      command: [
        "swift", "run",
        "--package-path", Swift.preparedDirectory(for: self).path,
        "test"
      ],
      reportProgress: reportProgress
    )
  }

  func buildXcode(platform: String, reportProgress: @escaping (String) -> Void) throws {
    try Swift.prepare(package: self, mode: .testing, reportProgress: reportProgress)
    try run(
      command: [
        "xcrun", "xcodebuild", "build",
        "-scheme", "Package",
        "-destination", "generic/platform=\(platform)"
      ],
      in: Swift.preparedDirectory(for: self),
      reportProgress: reportProgress
    )
  }

  func testXcode(platform: String, simulator: String, reportProgress: @escaping (String) -> Void) throws {
    try buildXcode(platform: platform, reportProgress: reportProgress)
    try run(
      command: [
        "xcrun", "xcodebuild", "test",
        "-scheme", "Package",
        "-destination", "platform=\(platform) Simulator,name=\(simulator)"
      ],
      in: Swift.preparedDirectory(for: self),
      reportProgress: reportProgress
    )
  }

  func testIOS(reportProgress: @escaping (String) -> Void) throws {
    let simulatorName: String
    #if compiler(>=6) // Xcode 16
      simulatorName = "iPhone 16"
    #else
      simulatorName = "iPhone 14"
    #endif
    try testXcode(platform: "iOS", simulator: simulatorName, reportProgress: reportProgress)
  }

  func testTVOS(reportProgress: @escaping (String) -> Void) throws {
    try testXcode(platform: "tvOS", simulator: "Apple TV", reportProgress: reportProgress)
  }

  func testWatchOS(reportProgress: @escaping (String) -> Void) throws {
    let simulatorName: String
    #if compiler(>=6) // Xcode 16
      simulatorName = "Apple Watch Series 10 (42mm)"
    #else
      simulatorName = "Apple Watch Series 5 (40mm)"
    #endif
    try testXcode(platform: "watchOS", simulator: simulatorName, reportProgress: reportProgress)
  }

  func loadModulesForNativeListing() throws -> [ModuleIntermediate] {
    return try loadModules(mode: .debugging)
  }
  func listNative(in modules: [ModuleIntermediate], platform: Platform.Type) -> [UnicodeText] {
    let entries = modules
      .lazy.map({ $0.listNative(for: platform) })
      .reduce([UniqueNativeImplementation: [UnicodeText]](), { UniqueNativeImplementation.union($0, $1) })
    var counts: [UnicodeText: Int] = [:]
    for entry in entries.keys {
      counts[entry.implementation, default: 0] += 1
    }
    return entries
      .lazy.map({ implementation, annotation in
        if annotation.isEmpty || counts[implementation.implementation] ?? 0 <= 1 {
          return implementation.implementation
        } else {
          return "\(implementation.implementation) • \(annotation.joined(separator: ", "))"
        }
      })
      .sorted(by: { $0.lexicographicallyPrecedes($1) })
  }
}
