import Foundation

import Saying

@main struct Scaffolding {

  private static let thisFile = URL(fileURLWithPath: #filePath)
  private static let packageRoot = thisFile
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
  private static let package = Package(location: packageRoot)

  private static let reportProgress: (String) -> Void = { print($0) }

  static func main() throws {

    // Platforms:

    // macOS: Xcode (Swift Package Manager), Swift
    // (1976‐04‐11 Apple Computer)

    // Windows: Visual Studio (MSBuild), Windows App SDK, C#
    // (1981‐08‐12 MS‐DOS)
    // • .NET Framework
    // (2002‐02‐13)
    // • .NET
    // (2016‐06‐27 .NET Core)

    // Web: HTML, JavaScript
    // (1991‐08‐06)

    // Ubuntu: build-essential (Make), C
    // (2004‐10‐20)

    // tvOS: from macOS, Xcode (Swift Package Manager), Swift
    // (2007‐01‐09)

    // iOS: from macOS, Xcode (Swift Package Manager), Swift
    // (2007‐06‐29)

    // Android: from Linux, Android Studio (Gradle), Kotlin
    // (2008‐09‐23)

    // Amazon Linux: Development Tools (Make), C
    // (2011‐09‐26)

    // watchOS: from macOS, Xcode (Swift Package Manager), Swift
    // (2015‐04‐24)
    
    let arguments = ProcessInfo.processInfo.arguments.dropFirst()
    switch arguments.first {
    case "rescaffold":
      try rescaffold(from: package, packageRoot: packageRoot, reportProgress: reportProgress)
    case "format":
      try package.format(reportProgress: reportProgress)
    case "prepare‐c":
      try C.prepare(package: package, mode: .testing, reportProgress: reportProgress)
    case "prepare‐c‐sharp":
      try CSharp.prepare(package: package, mode: .testing, reportProgress: reportProgress)
    case "prepare‐kotlin":
      try Kotlin.prepare(package: package, mode: .testing, reportProgress: reportProgress)
    case "build‐javascript":
      try JavaScript.prepare(package: package, mode: .testing, reportProgress: reportProgress)
    case "test‐c":
      try package.testC(reportProgress: reportProgress)
    case "test‐swift":
      try package.testSwift(reportProgress: reportProgress)
    case "test‐tvos":
      try package.testTVOS(reportProgress: reportProgress)
    case "test‐ios":
      try package.testIOS(reportProgress: reportProgress)
    case "test‐watchos":
      try package.testWatchOS(reportProgress: reportProgress)
    case "repin":
      try repin()
    default:
      try package.testSwift(reportProgress: reportProgress)
    }
  }

  static func platform(fromArgument argument: String?) -> Platform.Type {
    switch argument {
    case "c":
      return C.self
    case "c‐sharp":
      return CSharp.self
    case "javascript":
      return JavaScript.self
    case "kotlin":
      return Kotlin.self
    case "swift":
      return Swift.self
    default:
      fatalError("Unknown platform: “\(argument ?? "")”")
    }
  }

  static func rescaffold(
    from package: Package,
    packageRoot: URL,
    reportProgress: @escaping (String) -> Void
  ) throws {

    var shims: [String] = [
      "extension SayingSourceSlice {",
      "  public init(origin: UnicodeText, code: SayingSourceCodeSlice) {",
      "    self.init(origin, code)",
      "  }",
      "}",
    ]
    for node in [
      "ParsedDownArrowSyntax",
      "ParsedLeftArrowSyntax",
      "ParsedRightArrowSyntax",
      "ParsedClosingBraceSyntax",
      "ParsedOpeningBraceSyntax",
      "ParsedClosingBracketSyntax",
      "ParsedOpeningBracketSyntax",
      "ParsedClosingParenthesisSyntax",
      "ParsedOpeningParenthesisSyntax",
      "ParsedLineBreakSyntax",
      "ParsedParagraphBreakSyntax",
      "ParsedBulletCharacterSyntax",
      "ParsedOpeningQuestionMarkSyntax",
      "ParsedClosingQuestionMarkSyntax",
      "ParsedRightToLeftQuestionMarkSyntax",
      "ParsedGreekQuestionMarkSyntax",
      "ParsedOpeningExclamationMarkSyntax",
      "ParsedClosingExclamationMarkSyntax",
      "ParsedColonCharacterSyntax",
      "ParsedLeftChevronQuotationMarkSyntax",
      "ParsedLowQuotationMarkSyntax",
      "ParsedNinesQuotationMarkSyntax",
      "ParsedRightChevronQuotationMarkSyntax",
      "ParsedSixesQuotationMarkSyntax",
      "ParsedSlashSyntax",
      "ParsedSpaceSyntax",
      "ParsedSymbolInsertionMarkSyntax",
    ] {
      shims.append(contentsOf: [
        "",
        "extension \(node) {",
        "  public init(location: SayingSourceSlice) {",
        "    self.init(location)",
        "  }",
        "}",
      ])
    }
    shims.append(contentsOf: [
      "",
    ])

    var entryPoints: Set<UnicodeText> = [
      "compute(() -> Set<Unicode.Scalar>, cachingIn: Set<Unicode.Scalar>?) -> Set<Unicode.Scalar>",
      "UnicodeText.init(String.UnicodeScalarView)",
      "UnicodeText.init(UnicodeText)",
      "String.UnicodeScalarView.init(UnicodeText)",
      "UnicodeText.prepend(contentsOf: UnicodeText)",
      "[UnicodeText].joined() -> UnicodeText",
      "[UnicodeText].joined(separator: UnicodeText) -> UnicodeText",
      "UnicodeText.replace(UnicodeText, with: UnicodeText)",
      "[Set<UnicodeText>].appending(Set<UnicodeText>) -> [Set<UnicodeText>]",

      "UnicodeSegments.Boundary.hash(into: Hasher)",
      "UnicodeSegments.init(allOf: UnicodeText)",
      "UnicodeSegments.index(before: UnicodeSegments.Boundary) -> UnicodeSegments.Boundary",
      "UnicodeText.init(Slice<UnicodeSegments>)",
      "UnicodeSegments.underlyingScalarOffset(of: UnicodeSegments.Boundary) -> UInt64",
      "GitStyleSayingSource.init(origin: UnicodeText, code: UnicodeText)",
      "GitStyleSayingSource.parsed() -> SayingSource",
    ]
    for node in [
      "DownArrowSyntax",
      "LeftArrowSyntax",
      "RightArrowSyntax",
      "ClosingBraceSyntax",
      "OpeningBraceSyntax",
      "ClosingBracketSyntax",
      "OpeningBracketSyntax",
      "ClosingParenthesisSyntax",
      "OpeningParenthesisSyntax",
      "LineBreakSyntax",
      "ParagraphBreakSyntax",
      "BulletCharacterSyntax",
      "OpeningQuestionMarkSyntax",
      "ClosingQuestionMarkSyntax",
      "RightToLeftQuestionMarkSyntax",
      "GreekQuestionMarkSyntax",
      "OpeningExclamationMarkSyntax",
      "ClosingExclamationMarkSyntax",
      "ColonCharacterSyntax",
      "LeftChevronQuotationMarkSyntax",
      "LowQuotationMarkSyntax",
      "NinesQuotationMarkSyntax",
      "RightChevronQuotationMarkSyntax",
      "SixesQuotationMarkSyntax",
      "SlashSyntax",
      "SpaceSyntax",
      "SymbolInsertionMarkSyntax",
    ] as [UnicodeText] {
      entryPoints.insert("\(node).scalar: Unicode.Scalar")
      entryPoints.insert("\(node).init()")
      entryPoints.insert("\(node).children: [SyntaxNode]")
      entryPoints.insert("Parsed\(node).children: [ParsedSyntaxNode]")
      entryPoints.insert("SyntaxNode.init(\(node))")
      entryPoints.insert("ParsedSyntaxNode.init(Parsed\(node))")
    }

    try Swift.prepare(
      package: package,
      mode: .scaffolding,
      entryPoints: entryPoints,
      location: packageRoot
        .appendingPathComponent("Scaffolding")
        .appendingPathComponent("Generated")
        .appendingPathComponent("Swift")
        .appendingPathComponent("Saying"),
      shims: shims.joined(separator: "\n"),
      reportProgress: reportProgress
    )
  }

  static func repin() throws {
    let modules = try package.loadModulesForNativeListing()
    var cache = Cache(
      location: packageRoot.appendingPathComponent("Pins"),
      reportProgress: reportProgress,
      ignoredSubdirectories: []
    )
    for platform in allPlatforms {
      let list = package.listNative(in: modules, platform: platform)
      let git = list.joined(separator: "\n") + "\n" as UnicodeText
      try cache.update(["Native", "\(platform.directoryName).txt"], to: String(git))
    }
  }
}
