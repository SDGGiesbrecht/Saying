import Foundation

import Saying

enum JavaScript: Platform {

  static var directoryName: String {
    return "JavaScript"
  }
  static let ignoredDirectories: Set<[String]> = []
  static var indent: String {
    return "  "
  }
  static var fileSizeLimit: Int? {
    return nil
  }
  static var fileNameLengthLimit: Int? {
    return nil
  }

  static var allowsAllUnicodeIdentifiers: Bool {
    return true
  }
  static let allowedIdentifierStartGeneralCategories: Set<Unicode.GeneralCategory> = []
  static var allowedIdentifierStartCharacterPoints: [UInt32] {
    var values: [UInt32] = []
    values.append(0x24) // $
    values.append(0x5F) // _
    return values
  }
  static let additionalAllowedIdentifierContinuationGeneralCategories: Set<Unicode.GeneralCategory> = []
  static var additionalAllowedIdentifierContinuationCharacterPoints: [UInt32] {
    var values: [UInt32] = []
    values.append(contentsOf: 0x200C...0x200D) // ZWNJ–ZWJ
    return values
  }
  static var disallowedStringLiteralPoints: [UInt32] {
    var values: [UInt32] = []
    values.append(0x22) // "
    values.append(0x27) // '
    values.append(0x5C) // \
    return values
  }
  static var _allowedIdentifierStartCharactersCache: Set<Unicode.Scalar>?
  static var _allowedIdentifierContinuationCharactersCache: Set<Unicode.Scalar>?
  static var _disallowedStringLiteralCharactersCache: Set<Unicode.Scalar>?

  static var reservedIdentifiers: Set<UnicodeText> = [
    "break",
    "case",
    "catch",
    "class",
    "const",
    "continue",
    "debugger",
    "default",
    "delete",
    "do",
    "else",
    "enum",
    "export",
    "extends",
    "false",
    "finally",
    "for",
    "function",
    "if",
    "import",
    "in",
    "instanceof",
    "let",
    "new",
    "null",
    "return",
    "super",
    "switch",
    "this",
    "throw",
    "true",
    "try",
    "typeof",
    "var",
    "void",
    "while",
    "with",
  ]
  static var identifierLengthLimit: Int? {
    return nil
  }

  static func escapeForStringLiteral(character: Unicode.Scalar) -> String {
    return "\u{5C}u{\(String(character.value, radix: 16, uppercase: true))}"
  }

  static func literal(scalars: String, escaped: String) -> String {
    return "\u{22}\(escaped)\u{22}"
  }
  static func literal(scalar: Unicode.Scalar) -> String {
    return "0x\(String(scalar.value, radix: 16, uppercase: true))"
  }
  static func literal(number: String, typeNames: Set<UnicodeText>) -> String {
    return number.replacingOccurrences(of: "−", with: "-")
  }
  static func literal(byte: String) -> String {
    if byte.unicodeScalars.count == 2 {
      return "0x\(byte)"
    } else {
      return "0b\(byte.replacingOccurrences(of: " ", with: ""))"
    }
  }
  static func literal(unicodeScalarNumericalValue: String) -> String {
    return "0x\(unicodeScalarNumericalValue)"
  }
  static func listStart(listType: String, entryType: String) -> String {
    return "["
  }
  static func listEnd(listType: String, numberOfEntries: Int) -> String {
    return "]"
  }
  static func numberedParameter(position: Int, type: String?) -> String {
    return "p\(position)"
  }

  static func accessModifier(
    for access: AccessIntermediate,
    memberScope: Bool,
    mode: CompilationMode
  ) -> String? {
    return nil
  }

  static func partDeclaration(
    name: String,
    type: String,
    accessModifier: String?,
    noSetter: Bool
  ) -> String {
    return ""
  }

  static func caseReference(name: String, type: String, simple: Bool, ignoringValue: Bool) -> String {
    if simple {
      return "\(type).\(name)"
    } else {
      if ignoringValue {
        return "\(type).\(name)"
      } else {
        return "{ enumerationCase: \(type).\(name) }"
      }
    }
  }
  static func caseDeclaration(
    name: String,
    contents: String?,
    index: Int,
    simple: Bool,
    parentType: String
  ) -> String {
    return "\(name): \(index),"
  }
  static var needsSeparateCaseStorage: Bool {
    return false
  }
  static func caseStorageDeclaration(name: String, contents: String, parentType: String) -> String? {
    return nil
  }

  static var isTyped: Bool {
    return false
  }

  static func nativeNameDeclaration(of thing: Thing) -> UnicodeText? {
    return nil
  }
  static func nativeType(of thing: Thing) -> NativeThingImplementationIntermediate? {
    return nil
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
    return ""
  }
  static func actionReferencePrefix(isVariable: Bool) -> String? {
    return nil
  }

  static var infersConstructors: Bool {
    true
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
    return nil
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
    var result: [String] = [
      "const \(name) = Object.freeze({"
    ]
    for enumerationCase in cases {
      result.append("\(indent)\(enumerationCase)")
    }
    result.append(contentsOf: [
      "});"
    ])
    return result.joined(separator: "\n")
  }

  static func nativeNameDeclaration(of action: ActionIntermediate) -> UnicodeText? {
    return nil
  }
  static func nativeName(of parameter: ParameterIntermediate) -> String? {
    return nil
  }
  static func nativeLabel(of parameter: ParameterIntermediate, isCreation: Bool) -> String? {
    if isCreation {
      return sanitize(identifier: parameter.names.identifier(), leading: true, entire: true)
    } else {
      return nil
    }
  }
  static func nativeImplementation(of action: ActionIntermediate) -> NativeActionImplementationIntermediate? {
    return action.javaScript
  }

  static func parameterDeclaration(label: String?, name: String, type: String, isThrough: Bool) -> String {
    return name
  }
  static func parameterDeclaration(label: String?, name: String, parameters: String, returnValue: String) -> String {
    return name
  }
  static var extensionsUseFirstParameter: Bool {
    return false
  }
  static func createInstance(of type: String, parts: String) -> String {
    return "{\(parts)}"
  }
  static func constructorSetter(name: String) -> String {
    return ""
  }
  static func localStorage(named name: String, ofType type: String, containing contents: String) -> String {
    return "const \(name) = \(contents);"
  }
  static var needsReferencePreparation: Bool {
    return true
  }
  static func prepareReference(to argument: String, type: String, update: Bool) -> String? {
    let keyword = update ? "" : "let "
    let name = sanitize(identifier: UnicodeText(argument), leading: true, entire: false)
    return "\(keyword)\(name)Reference = { value: \(argument) };"
  }
  static func passReference(to argument: String, forwarding: Bool, isAddressee: Bool) -> String {
    if forwarding {
      return argument
    } else {
      return "\(sanitize(identifier: UnicodeText(argument), leading: true, entire: false))Reference"
    }
  }
  static func unpackReference(to argument: String) -> String? {
    return "\(argument) = \(sanitize(identifier: UnicodeText(argument), leading: true, entire: false))Reference.value;"
  }
  static func dereference(throughParameter: String, forwarding: Bool) -> String {
    let suffix = forwarding ? "" : ".value"
    return "\(throughParameter)\(suffix)"
  }

  static var emptyReturnType: String? {
    return nil
  }
  static var emptyReturnTypeForActionType: String {
    return "undefined"
  }
  static func returnSection(with returnValue: String, isProperty: Bool) -> String? {
    return nil
  }
  static func signature(callSection: UnicodeText, returnSection: UnicodeText) -> UnicodeText {
    return callSection
  }

  static var needsForwardDeclarations: Bool { false }
  static func forwardActionDeclaration(name: String, parameters: String, returnSection: String?) -> String? {
    return nil
  }

  static func coverageRegistration(index: Int) -> String {
    return "registerCoverage(\(index));"
  }

  static func statement(expression: String) -> String {
    return expression.appending(";")
  }
  static func deadEnd() -> String {
    "throw new Error();"
  }
  static func returnDelayStorage(type: String?) -> String {
    if type != nil {
      return "const returnValue = "
    } else {
      return ""
    }
  }
  static var delayedReturn: String {
    return " return returnValue;"
  }

  static var functionImplementationSizeLimit: Int? {
    return nil
  }
  static var localConstantKeyword: String? {
    return "const"
  }
  static var actionContinuationKeyword: String? {
    return "function"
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
    var result: [String] = [
      "function \(name)(\(parameters)) {",
    ]
    if let coverage = coverageRegistration {
      result.append(coverage)
    }
    for statement in implementation {
      result.append(contentsOf: [
        "\(statement)",
      ])
    }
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
    var closure = [
      "((\(parameters)) => {",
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
    return "(\(fromOutside)) => \(passedFunction)(\(forFurtherIn))"
  }

  static let staticEvaluations: [String : String] = [:]
  static let staticEvaluationEliminationPrefixes: [String] = []

  static var fileSettings: String? {
    return nil
  }
  static func statementImporting(_ importTarget: String, condition: String?) -> String {
    return importTarget
  }

  static let preexistingNativeRequirements: Set<String> = []
  static func isAlgorithmicallyPreexistingNativeRequirement(source: String) -> Bool {
    return false
  }
  static let nativeRequirementsRequiringAdjustment: [String: String] = [:]

  static var importsNeededByDeadEnd: Set<ImportIntermediate> {
    return []
  }
  static var importsNeededByTestScaffolding: Set<ImportIntermediate> {
    return []
  }

  static var currentTestVariableFile: String {
    return "currentTest"
  }
  static var currentTestVariable: String {
    return "let currentTest;"
  }

  static var coverageRegionIndexFile: String {
    return "coverageRegions"
  }
  static func coverageRegionIndex(regions: [String]) -> [String] {
    var result: [String] = [
      "let coverageRegions = [",
    ]
    for region in regions {
      result.append("\(indent)\u{22}\(region)\u{22},")
    }
    result.append(contentsOf: [
      "];",
    ])
    return result
  }

  static var registerCoverageAction: [String] {
    return [
      "function registerCoverage(index) {",
      "\(indent)coverageRegions[index] = null;",
      "}",
    ]
  }
  static var verificationScaffoldingFile: String {
    return "console.assert"
  }
  static var verificationScaffolding: [String]? {
    return nil
  }
  static func register(test: String, ordinal: Int) -> String {
    return "currentTest = \u{22}\(sanitize(stringLiteral: test))\u{22};"
  }

  static var testSummaryFile: String {
    return "test"
  }
  static func testSummary(testCalls: [String]) -> [String] {
    var result = [
      "",
      "function test() {",
    ]
    result.append(contentsOf: testCalls)
    result.append(contentsOf: [
      "\(indent)let anyRemaining = false;",
      "\(indent)coverageRegions.forEach(region => {",
      "\(indent)\(indent)if (region != null) {",
      "\(indent)\(indent)\(indent)console.log(region);",
      "\(indent)\(indent)\(indent)anyRemaining = true;",
      "\(indent)\(indent)}",
      "\(indent)})",
      "\(indent)console.assert(!anyRemaining);",
      "}"
    ])
    return result
  }

  static var testEntryPointFile: String {
    return "test"
  }
  static func testEntryPoint() -> [String]? {
    return [
      "test();",
    ]
  }

  static var supportsMultiFileMode: Bool {
    return false
  }
  static func mainSourceFileName(libraryName: String) -> String {
    return "Package"
  }
  static func sourceSubdirectory(mode: CompilationMode, libraryName: String) -> [String] {
    return []
  }
  static var sourceFileExtension: String {
    return "js"
  }

  static func createOtherProjectContainerFiles(
    projectDirectory: inout Cache,
    mode: CompilationMode,
    libraryName: String
  ) throws {
    try projectDirectory.update(
      ["Test.html"],
      to: ([
        "<html>",
        "  <head>",
        "    <script src=\u{22}Package.js\u{22}></script>",
        "  </head>",
        "  <body>",
        "    <script>",
        "      test();",
        "    </script>",
        "  </body>",
        "</html>",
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
    return false
  }
  static var emptyParameterLabel: UnicodeText {
    return ""
  }
  static var parameterLabelSuffix: UnicodeText {
    return ""
  }
  static var memberPrefix: UnicodeText? {
    return nil
  }
  static var staticMemberInfix: UnicodeText? {
    return nil
  }
  static var staticMemberInferredType: UnicodeText? {
    return nil
  }
  static var overridePrefix: UnicodeText? {
    return nil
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
