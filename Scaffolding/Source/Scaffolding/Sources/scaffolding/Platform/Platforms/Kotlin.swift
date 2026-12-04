import Foundation

import Saying

enum Kotlin: Platform {

  static var directoryName: String {
    "Kotlin"
  }
  static let ignoredDirectories: Set<[String]> = [
    ["gradlew"],
    ["gradlew.bat"],
    ["gradle"],
    ["app", "build"],
  ]
  static var indent: String {
    return "    "
  }
  static var fileSizeLimit: Int? {
    return 2500 * 1000 // idea.max.intellisense.filesize; exceeding it broke the build in the Android CI
  }
  static var fileNameLengthLimit: Int? {
    return nil
  }

  static var allowsAllUnicodeIdentifiers: Bool {
    return false
  }
  static let allowedIdentifierStartGeneralCategories: Set<Unicode.GeneralCategory> = [
    .uppercaseLetter, // Lu
    .lowercaseLetter, // Ll
    .titlecaseLetter, // Lt
    .modifierLetter, // Lm
    .otherLetter, // Lo
  ]
  static var allowedIdentifierStartCharacterPoints: [UInt32] {
    var values: [UInt32] = []
    values.append(0x5F) // _
    return values
  }
  static let additionalAllowedIdentifierContinuationGeneralCategories: Set<Unicode.GeneralCategory> = [
    .decimalNumber // Nd
  ]
  static var additionalAllowedIdentifierContinuationCharacterPoints: [UInt32] {
    return []
  }
  static var disallowedStringLiteralPoints: [UInt32] {
    var values: [UInt32] = []
    values.append(0x22) // "
    values.append(0x24) // $
    values.append(0x5C) // \
    return values
  }
  static var _allowedIdentifierStartCharactersCache: Set<Unicode.Scalar>?
  static var _allowedIdentifierContinuationCharactersCache: Set<Unicode.Scalar>?
  static var _disallowedStringLiteralCharactersCache: Set<Unicode.Scalar>?

  static var reservedIdentifiers: Set<UnicodeText> = [
    "as",
    "break",
    "class",
    "continue",
    "do",
    "else",
    "false",
    "for",
    "fun",
    "if",
    "in",
    "interface",
    "is",
    "null",
    "object",
    "package",
    "return",
    "super",
    "this",
    "throw",
    "true",
    "try",
    "typealias",
    "typeof",
    "val",
    "var",
    "when",
    "while",
  ]
  static var identifierLengthLimit: Int? {
    return 128 // 248 caused compiler‐generated files to exceed file name size limits in the Android CI.
  }

  static func escapeForStringLiteral(character: Unicode.Scalar) -> String {
    return character.utf16.map({ code in
      var digits = String(code, radix: 16, uppercase: true)
      while digits.unicodeScalars.count < 4 {
        digits = "0\(digits)"
      }
      return "\u{5C}u\(digits)"
    }).joined()
  }

  static func literal(scalars: String, escaped: String) -> String {
    return "\u{22}\(escaped)\u{22}"
  }
  static func literal(scalar: Unicode.Scalar) -> String {
    return "0x\(String(scalar.value, radix: 16, uppercase: true))"
  }
  static func literal(number: String, typeNames: Set<UnicodeText>) -> String {
    let value = number.replacingOccurrences(of: "−", with: "-")
    let signSuffix: String
    let lengthSuffix: String
    let type: String?
    if typeNames.contains(LiteralIntermediate.naturalNumberName) {
      signSuffix = "u"
      lengthSuffix = "L"
      type = nil
    } else if typeNames.contains(LiteralIntermediate.integerName) {
      signSuffix = ""
      lengthSuffix = "L"
      type = nil
    } else if typeNames.contains(LiteralIntermediate.platformFixedWidthNaturalNumberName) {
      signSuffix = "u"
      lengthSuffix = ""
      type = nil
    } else if typeNames.contains(LiteralIntermediate.platformFixedWidthIntegerName) {
      signSuffix = ""
      lengthSuffix = ""
      type = nil
    } else if typeNames.contains(LiteralIntermediate.eightBitNaturalNumberName) {
      signSuffix = "u"
      lengthSuffix = ""
      type = "UByte"
    } else if typeNames.contains(LiteralIntermediate.memoryOffsetName) {
      signSuffix = ""
      lengthSuffix = ""
      type = nil // Int
    } else {
      fatalError("Unknown number literal type: \(typeNames)")
    }
    let literal = "\(value)\(signSuffix)\(lengthSuffix)"
    if let type = type {
      return "\(value).to\(type)()"
    } else {
      return literal
    }
  }
  static func literal(byte: String) -> String {
    let base: String
    if byte.unicodeScalars.count == 2 {
      base = "0x\(byte)"
    } else {
      base = "0b\(byte.replacingOccurrences(of: " ", with: "_"))"
    }
    return "\(base).toByte()"
  }
  static func literal(unicodeScalarNumericalValue: String) -> String {
    return "0x\(unicodeScalarNumericalValue)"
  }
  static func listStart(listType: String, entryType: String) -> String {
    return "listOf("
  }
  static func listEnd(listType: String, numberOfEntries: Int) -> String {
    return ")"
  }
  static func numberedParameter(position: Int, type: String?) -> String {
    return "p\(position)"
  }

  static func accessModifier(
    for access: AccessIntermediate,
    memberScope: Bool,
    mode: CompilationMode
  ) -> String? {
    switch access {
    case .nowhere:
      return "private"
    case .file, .unit:
      // Cannot be “private”, due to differences in meaning between classes and members. A “private” member can only be used within the same class, not in the rest of the file as required. Once members are elevated to “internal”, their signatures cannot reference “private” classes as required. Elevating classes to “internal” means everything is just “internal” anyway.
      return "internal"
    case .clients:
      switch mode.libraryAccessMode {
      case .unit:
        return "internal"
      case .clients:
        return nil // public
      }
    }
  }

  static func partDeclaration(
    name: String,
    type: String,
    accessModifier: String?,
    noSetter: Bool
  ) -> String {
    let access = accessModifier.map({ "\($0) " }) ?? ""
    let keyword = noSetter ? "val" : "var"
    return "\(access)\(keyword) \(name): \(type)"
  }

  static func caseReference(name: String, type: String, simple: Bool, ignoringValue: Bool) -> String {
    return "\(type).\(name)"
  }
  static func caseDeclaration(
    name: String,
    contents: String?,
    index: Int,
    simple: Bool,
    parentType: String
  ) -> String {
    if simple {
      return "\(name),"
    } else {
      if let contents = contents {
        return "class \(name)(val value: \(contents)) : \(parentType)()"
      } else {
        return "object \(name) : \(parentType)()"
      }
    }
  }
  static var needsSeparateCaseStorage: Bool {
    return false
  }
  static func caseStorageDeclaration(name: String, contents: String, parentType: String) -> String? {
    return nil
  }

  static var isTyped: Bool {
    return true
  }

  static func nativeNameDeclaration(of thing: Thing) -> UnicodeText? {
    return nil
  }
  static func nativeType(of thing: Thing) -> NativeThingImplementationIntermediate? {
    return thing.kotlin
  }
  static func repair(compoundNativeType: String) -> String {
    return compoundNativeType
  }
  static func synthesizedHold(on thing: String) -> NativeActionExpressionIntermediate? {
    return nil
  }
  static func synthesizedRelease(of thing: String) -> NativeActionExpressionIntermediate? {
    return nil
  }
  static func synthesizedCopy(of thing: String) -> NativeActionExpressionIntermediate? {
    return nil
  }
  static func synthesizedDetachment(from thing: String) -> NativeActionExpressionIntermediate? {
    return nil
  }
  static func actionType(parameters: String, returnValue: String) -> String {
    return "(\(parameters)) -> \(returnValue)"
  }
  static func actionReferencePrefix(isVariable: Bool) -> String? {
    if isVariable {
      return nil
    } else {
      return "::"
    }
  }

  static var infersConstructors: Bool {
    return true
  }
  static func detachDeclaration(
    name: String,
    copyOld: String,
    releaseOld: String
  ) -> String {
    return ""
  }
  static func thingDeclaration(
    name: String,
    components: [String],
    accessModifier: String?,
    constructorParameters: [String],
    constructorAccessModifier: String?,
    constructorSetters: [String],
    otherMembers: [String],
    isReferenceCounted: Bool,
    synthesizeReferenceCounting: Bool,
    componentHolds: [String],
    componentReleases: [String],
    copyOld: String?,
    releaseOld: String?
  ) -> String? {
    let access = accessModifier.map({ "\($0) " }) ?? ""
    let constructorAccess = constructorAccessModifier == accessModifier
      ? ""
      : constructorAccessModifier.map({ " \($0) constructor" }) ?? ""
    let properties = components.joined(separator: ", ")
    var result: [String] = [
      "\(access)class \(name)\(constructorAccess)(\(properties)) {",
    ]
    for member in otherMembers {
      result.append("")
      result.append("\(indent)\(member.replacingOccurrences(of: "\n", with: "\n\(indent)"))")
    }
    result.append(contentsOf: [
      "}",
    ])
    return result.joined(separator: "\n")
  }
  static func enumerationTypeDeclaration(
    name: String,
    cases: [String],
    accessModifier: String?,
    simple: Bool,
    storageCases: [String],
    otherMembers: [String],
    isReferenceCounted: Bool,
    synthesizeReferenceCounting: Bool,
    componentHolds: [(String, String)],
    componentReleases: [(String, String)],
    componentReferenceCountingExhaustive: Bool,
    copyOld: String?,
    releaseOld: String?
  ) -> String {
    let access = accessModifier.map({ "\($0) " }) ?? ""
    let keyword = simple ? "enum" : "sealed"
    var result: [String] = [
      "\(access)\(keyword) class \(name) {"
    ]
    for enumerationCase in cases {
      result.append("\(indent)\(enumerationCase)")
    }
    for member in otherMembers {
      result.append("")
      result.append("\(indent)\(member.replacingOccurrences(of: "\n", with: "\n\(indent)"))")
    }
    result.append(contentsOf: [
      "}"
    ])
    return result.joined(separator: "\n")
  }

  static func nativeNameDeclaration(of action: ActionIntermediate) -> UnicodeText? {
    return action.nativeNames.kotlin
  }
  static func nativeName(of parameter: ParameterIntermediate) -> String? {
    return parameter.nativeNames.kotlin.map({ String($0) })
  }
  static func nativeLabel(of parameter: ParameterIntermediate, isCreation: Bool) -> String? {
    return nil
  }
  static func nativeImplementation(of action: ActionIntermediate) -> NativeActionImplementationIntermediate? {
    return action.kotlin
  }

  static func parameterDeclaration(label: String?, name: String, type: String, isThrough: Bool) -> String {
    let modifiedType = isThrough ? "MutableList<\(type)>" : type
    return "\(name): \(modifiedType)"
  }
  static func parameterDeclaration(label: String?, name: String, parameters: String, returnValue: String) -> String {
    "\(name): \(actionType(parameters: parameters, returnValue: returnValue))"
  }
  static var extensionsUseFirstParameter: Bool {
    return false
  }
  static func createInstance(of type: String, parts: String) -> String {
    return "\(type)(\(parts))"
  }
  static func constructorSetter(name: String) -> String {
    return ""
  }
  static func localStorage(named name: String, ofType type: String, containing contents: String) -> String {
    return "val \(name): \(type) = \(contents)"
  }
  static var needsReferencePreparation: Bool {
    return true
  }
  static func prepareReference(to argument: String, type: String, update: Bool) -> String? {
    let keyword = update ? "" : "var "
    let name = sanitize(identifier: UnicodeText(argument), leading: true, entire: false)
    return "\(keyword)\(name)Reference = mutableListOf<\(type)>(\(argument))"
  }
  static func passReference(to argument: String, forwarding: Bool, isAddressee: Bool) -> String {
    if forwarding {
      return argument
    } else {
      return "\(sanitize(identifier: UnicodeText(argument), leading: true, entire: false))Reference"
    }
  }
  static func unpackReference(to argument: String) -> String? {
    return "\(argument) = \(sanitize(identifier: UnicodeText(argument), leading: true, entire: false))Reference[0]"
  }
  static func dereference(throughParameter: String, forwarding: Bool) -> String {
    let suffix = forwarding ? "" : "[0]"
    return "\(throughParameter)\(suffix)"
  }

  static var emptyReturnType: String? {
    return nil
  }
  static var emptyReturnTypeForActionType: String {
    return "Unit"
  }
  static func returnSection(with returnValue: String, isProperty: Bool) -> String? {
    return ": \(returnValue)"
  }
  static func signature(callSection: UnicodeText, returnSection: UnicodeText) -> UnicodeText {
    return "\(callSection)\(returnSection)"
  }

  static var needsForwardDeclarations: Bool { false }
  static func forwardActionDeclaration(name: String, parameters: String, returnSection: String?) -> String? {
    return nil
  }

  static func coverageRegistration(index: Int) -> String {
    return "registerCoverage(\(index))"
  }

  static func statement(expression: String) -> String {
    return expression
  }
  static func deadEnd() -> String {
    "exitProcess(1)"
  }
  static func returnDelayStorage(type: String?) -> String {
    if type != nil {
      return "val returnValue = "
    } else {
      return ""
    }
  }
  static var delayedReturn: String {
    return "; return returnValue"
  }

  static var functionImplementationSizeLimit: Int? {
    // The actual limit applies to the resulting bytecode, not source code, and is thus unknowable.
    // This value was arrived at experimentally, and should be tightened if the limit ever trips again.
    return 1 << 18
  }
  static var localConstantKeyword: String? {
    return "val"
  }
  static var actionContinuationKeyword: String? {
    return "fun"
  }
  static func parameter(toContinueLocal local: String) -> String {
    return local
  }
  static func actionDeclaration(
    name: String,
    parameters: String,
    returnSection: String?,
    accessModifier: String?,
    coverageRegistration: String?,
    implementation: [String],
    parentType: String?,
    extendsFirstParameter: Bool,
    isStatic: Bool,
    isMutating: Bool,
    isAbsorbedMember: Bool,
    isOverride: Bool,
    propertyInstead: Bool,
    initializerInstead: Bool,
    extractedDeclarations: [String]
  ) -> UniqueDeclaration {
    let access = isOverride ? "public " : accessModifier.map({ "\($0) " }) ?? ""
    let override = isOverride ? "override " : ""
    var isEqualsOperator = false
    var adjustedParameters = parameters
    if isOverride && name == "equals" {
      isEqualsOperator = true
      adjustedParameters = "other: Any?"
    }
    let declarationUpToNameEnd = "fun \(name)"
    let declarationAfterNameEndToEndOfParameters = "(\(adjustedParameters)"
    let declarationAfterParameters = ")\(returnSection ?? "")"
    var result: [String] = [
      "\(access)\(override)\(declarationUpToNameEnd)\(declarationAfterNameEndToEndOfParameters)\(declarationAfterParameters) {",
    ]
    if isEqualsOperator {
      result.append(contentsOf: [
        "\(indent)if (this === other) return true",
        "\(indent)if (other !is \(parentType!)) return false",
      ])
    }
    if let coverage = coverageRegistration {
      result.append(coverage)
    }
    result.append(contentsOf: implementation)
    result.append(contentsOf: [
      "}",
    ])
    return UniqueDeclaration(
      full: (extractedDeclarations + result).joined(separator: "\n"),
      uniquenessDefinition: result.joined(separator: "\n")
    )
  }
  static var needsFunctionLiteralsExtracted: Bool {
    return false
  }
  static var needsFunctionLiteralsWithThroughParametersExtracted: Bool {
    return false
  }
  static func functionLiteral(
    assignedName: String?,
    parameters: String,
    parameterTypes: String,
    returnType: String?,
    implementation: [String],
    inlined: Bool
  ) -> String {
    var returnSection = ""
    if let type = returnType,
      let section = self.returnSection(with: type, isProperty: false) {
      returnSection = section
    }
    var closure = [
      "(fun(\(parameters))\(returnSection) {",
    ]
    for line in implementation {
      closure.append("\(indent)\(line)")
    }
    closure.append(contentsOf: [
      "})"
    ])
    return closure.joined(separator: "\n")
  }
  static func wrap(
    passedFunction: String,
    rearrangingParametersFrom fromOutside: String,
    to forFurtherIn: String,
    wrapperName: String?,
    returnType: String?
  ) -> String {
    return "{ \(fromOutside) -> \(passedFunction)(\(forFurtherIn)) }"
  }

  static let staticEvaluations: [String : String] = [
    // These should be handled at the intermediate stage, but compile‐time evaluation is not available yet.
    // Until then, these replacements are required in order to evade compiler warnings.
    "null != null": "false",
    "null == null": "true",
    "null != true": "true",
    "null == true": "false",
    "true != null": "true",
    "true == null": "false",
  ]
  static let staticEvaluationEliminationPrefixes: [String] = []

  static var fileSettings: String? {
    return nil
  }
  static func statementImporting(_ importTarget: String, condition: String?) -> String {
    return "import \(importTarget).*"
  }

  static let preexistingNativeRequirements: Set<String> = []
  static func isAlgorithmicallyPreexistingNativeRequirement(source: String) -> Bool {
    return false
  }
  static let nativeRequirementsRequiringAdjustment: [String: String] = [:]

  static var importsNeededByDeadEnd: Set<ImportIntermediate> {
    return Set(["kotlin.system"].lazy.map { ImportIntermediate(name: $0) })
  }
  static var importsNeededByTestScaffolding: Set<ImportIntermediate> {
    return []
  }

  static var currentTestVariableFile: String {
    return "currentTest"
  }
  static var currentTestVariable: String {
    return "var currentTest: String = \u{22}\u{22}"
  }

  static var coverageRegionIndexFile: String {
    return "coverageRegions"
  }
  static func coverageRegionIndex(regions: [String]) -> [String] {
    var result: [String] = [
      "fun initializeCoverageRegions(): MutableList<String?> {",
    ]
    var implementation: [String] = [
      "val coverageRegions: MutableList<String?> = mutableListOf()",
    ]
    for region in regions {
      implementation.append("coverageRegions += \u{22}\(region)\u{22}")
    }
    implementation.append(contentsOf: [
      "return coverageRegions",
    ])
    result.append(
      contentsOf: splitFunctionImplementationIfTooLong(
        implementation: implementation,
        indent: indent,
        subcall: { "initializeCoverageRegions\($0)(\($1 ?? ""))" },
        subdeclaration: { "\(actionContinuationKeyword!) initializeCoverageRegions\($0)(\($1 ?? "")): MutableList<String?>" }
      )
    )
    result.append(contentsOf: [
      "}",
      "",
      "val coverageRegions: MutableList<String?> = initializeCoverageRegions()",
    ])
    return result
  }

  static var registerCoverageAction: [String] {
    return [
      "fun registerCoverage(index: Int) {",
      "\(indent)coverageRegions[index] = null",
      "}",
    ]
  }
  static var verificationScaffoldingFile: String {
    return "assert"
  }
  static var verificationScaffolding: [String]? {
    return nil
  }
  static func register(test: String, ordinal: Int) -> String {
    return "currentTest = \u{22}\(sanitize(stringLiteral: test))\u{22}"
  }

  static var testSummaryFile: String {
    return "test"
  }
  static func testSummary(testCalls: [String]) -> [String] {
    var result: [String] = [
      "",
      "fun test() {",
    ]
    result.append(contentsOf: testCalls)
    result.append(contentsOf: [
      "\(indent)var anyRemaining = false",
      "\(indent)for (region in coverageRegions) {",
      "\(indent)\(indent)if (region != null) {",
      "\(indent)\(indent)\(indent)println(region)",
      "\(indent)\(indent)\(indent)anyRemaining = true",
      "\(indent)\(indent)}",
      "\(indent)}",
      "\(indent)assert(!anyRemaining)",
      "}"
    ])
    return result
  }

  static var testEntryPointFile: String {
    return "main"
  }
  static func testEntryPoint() -> [String]? {
    return [
      "fun main() {",
      "\(indent)test()",
      "}",
    ]
  }

  static var supportsMultiFileMode: Bool {
    return true
  }
  static func mainSourceFileName(libraryName: String) -> String {
    return libraryName
  }
  static func sourceSubdirectory(mode: CompilationMode, libraryName: String) -> [String] {
    return ["app", "src", "main", "kotlin"]
  }
  static var sourceFileExtension: String {
    return "kt"
  }

  static func createOtherProjectContainerFiles(
    projectDirectory: inout Cache,
    mode: CompilationMode,
    libraryName: String
  ) throws {
    try projectDirectory.update(
      ["gradle.properties"],
      to: ([
        "android.useAndroidX=true",
        "org.gradle.jvmargs=-Xmx4g", // 2G ran out in the Android CI.
        "kotlin.daemon.jvmargs=-Xmx8g", // 4G ran out in the Android CI.
      ] as [String]).joined(separator: "\n").appending("\n")
    )
    try projectDirectory.update(
      ["settings.gradle.kts"],
      to: ([
        "pluginManagement {",
        "\(indent)repositories {",
        "\(indent)\(indent)gradlePluginPortal()",
        "\(indent)\(indent)google()",
        "\(indent)\(indent)mavenCentral()",
        "\(indent)}",
        "}",
        "",
        "dependencyResolutionManagement {",
        "\(indent)repositories {",
        "\(indent)\(indent)google()",
        "\(indent)\(indent)mavenCentral()",
        "\(indent)}",
        "}",
        "",
        "rootProject.name = \u{22}\(libraryName)\u{22}",
        "include(\u{22}:app\u{22})",
      ] as [String]).joined(separator: "\n").appending("\n")
    )
    try projectDirectory.update(
      ["lint.xml"],
      to: ([
        "<?xml version=\u{22}1.0\u{22} encoding=\u{22}UTF-8\u{22}?>",
        "<lint>",
        "\(indent)<issue id=\u{22}GradleDependency\u{22} severity=\u{22}ignore\u{22} />",
        "</lint>",
      ] as [String]).joined(separator: "\n").appending("\n")
    )
    try projectDirectory.update(
      ["build.gradle.kts"],
      to: ([
        "plugins {",
        "\(indent)id(\u{22}com.android.application\u{22}) version \u{22}8.6.0\u{22} apply false",
        "\(indent)id(\u{22}org.jetbrains.kotlin.android\u{22}) version \u{22}2.0.20\u{22} apply false",
        "}",
      ] as [String]).joined(separator: "\n").appending("\n")
    )
    try projectDirectory.update(
      ["app", "build.gradle.kts"],
      to: ([
        "plugins {",
        "\(indent)id(\u{22}com.android.application\u{22})",
        "\(indent)id(\u{22}org.jetbrains.kotlin.android\u{22})",
        "}",
        "",
        "kotlin {",
        "\(indent)jvmToolchain(11)",
        "\(indent)compilerOptions {",
        "\(indent)\(indent)allWarningsAsErrors = providers.gradleProperty(\u{22}checkForWarnings\u{22}).isPresent",
        "\(indent)}",
        "}",
        "",
        "android {",
        "\(indent)namespace = \u{22}com.example.test\u{22}",
        "\(indent)compileSdk = 34",
        "\(indent)defaultConfig {",
        "\(indent)\(indent)minSdk = 21",
        "\(indent)\(indent)testInstrumentationRunner = \u{22}androidx.test.runner.AndroidJUnitRunner\u{22}",
        "\(indent)}",
        "}",
        "",
        "dependencies {",
        "\(indent)androidTestImplementation(\u{22}androidx.test:runner:1.6.1\u{22})",
        "}",
      ] as [String]).joined(separator: "\n").appending("\n")
    )
    try projectDirectory.update(
      ["app", "src", "main", "AndroidManifest.xml"],
      to: ([
        "<?xml version=\u{22}1.0\u{22} encoding=\u{22}utf-8\u{22}?>",
        "<manifest xmlns:android=\u{22}http://schemas.android.com/apk/res/android\u{22}",
        "\(indent)xmlns:tools=\u{22}http://schemas.android.com/tools\u{22}>",
        "</manifest>",
      ] as [String]).joined(separator: "\n").appending("\n")
    )
    try projectDirectory.update(
      ["app", "src", "androidTest", "kotlin", "WrappedTests.kt"],
      to: ([
        "import org.junit.Test",
        "",
        "class WrappedTests {",
        "\(indent)@Test fun testProject() {",
        "\(indent)\(indent)test()",
        "\(indent)}",
        "}",
      ] as [String]).joined(separator: "\n").appending("\n")
    )
  }

  static var usesSnakeCase: Bool {
    return true
  }
  static var permitsParameterLabels: Bool {
    return false
  }
  static var permitsOverloads: Bool {
    return true
  }
  static var emptyParameterLabel: UnicodeText {
    return ""
  }
  static var parameterLabelSuffix: UnicodeText {
    return ""
  }
  static var memberPrefix: UnicodeText? {
    return "()."
  }
  static var staticMemberInfix: UnicodeText? {
    return "."
  }
  static var staticMemberInferredType: UnicodeText? {
    return nil
  }
  static var overridePrefix: UnicodeText? {
    return "override "
  }
  static var variablePrefix: UnicodeText? {
    return nil
  }
  static var initializerSuffix: UnicodeText? {
    return nil
  }
  static var initializerName: UnicodeText {
    return ""
  }
}
