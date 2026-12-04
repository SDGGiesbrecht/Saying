import Foundation

import Saying

enum CSharp: Platform {

  static var directoryName: String {
    return "C♯"
  }
  static let ignoredDirectories: Set<[String]> = [
    ["obj"],
    ["bin"],
  ]
  static var indent: String {
    return "    "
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
    values.append(0x5F) // _
    return values
  }
  static let additionalAllowedIdentifierContinuationGeneralCategories: Set<Unicode.GeneralCategory> = []
  static var additionalAllowedIdentifierContinuationCharacterPoints: [UInt32] {
    return []
  }
  static var disallowedStringLiteralPoints: [UInt32] {
    var values: [UInt32] = []
    values.append(0x22) // "
    values.append(0x5C) // \
    return values
  }
  static var _allowedIdentifierStartCharactersCache: Set<Unicode.Scalar>?
  static var _allowedIdentifierContinuationCharactersCache: Set<Unicode.Scalar>?
  static var _disallowedStringLiteralCharactersCache: Set<Unicode.Scalar>?

  static var reservedIdentifiers: Set<UnicodeText> = [
    "abstract",
    "as",
    "base",
    "bool",
    "break",
    "byte",
    "case",
    "catch",
    "char",
    "checked",
    "class",
    "const",
    "continue",
    "decimal",
    "default",
    "delegate",
    "do",
    "double",
    "else",
    "enum",
    "event",
    "explicit",
    "extern",
    "false",
    "finally",
    "fixed",
    "float",
    "for",
    "foreach",
    "goto",
    "if",
    "implicit",
    "in",
    "int",
    "interface",
    "internal",
    "is",
    "lock",
    "long",
    "namespace",
    "new",
    "null",
    "object",
    "operator",
    "out",
    "override",
    "params",
    "private",
    "protected",
    "public",
    "readonly",
    "ref",
    "return",
    "sbyte",
    "sealed",
    "short",
    "sizeof",
    "stackalloc",
    "static",
    "string",
    "struct",
    "switch",
    "this",
    "throw",
    "true",
    "try",
    "typeof",
    "uint",
    "ulong",
    "unchecked",
    "unsafe",
    "ushort",
    "using",
    "virtual",
    "void",
    "volatile",
    "while"
  ]
  static var identifierLengthLimit: Int? {
    return 512 // 1024 exceeded metadata limits in Windows CI.
  }

  static func escapeForStringLiteral(character: Unicode.Scalar) -> String {
    var digits = String(character.value, radix: 16, uppercase: true)
    while digits.unicodeScalars.count < 8 {
      digits = "0\(digits)"
    }
    return "\u{5C}U\(digits)"
  }

  static func literal(scalars: String, escaped: String) -> String {
    return "\u{22}\(escaped)\u{22}"
  }
  static func literal(scalar: Unicode.Scalar) -> String {
    return "new Rune(0x\(String(scalar.value, radix: 16, uppercase: true)))"
  }
  static func literal(number: String, typeNames: Set<UnicodeText>) -> String {
    return number.replacingOccurrences(of: "−", with: "-")
  }
  static func literal(byte: String) -> String {
    if byte.unicodeScalars.count == 2 {
      return "0x\(byte)"
    } else {
      return "0b_\(byte.replacingOccurrences(of: " ", with: "_"))"
    }
  }
  static func literal(unicodeScalarNumericalValue: String) -> String {
    return "0x\(unicodeScalarNumericalValue)"
  }
  static func listStart(listType: String, entryType: String) -> String {
    return "new \(listType)() {"
  }
  static func listEnd(listType: String, numberOfEntries: Int) -> String {
    return "}"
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
    case .file, .unit, .clients:
      // “file” is too new
      switch mode.libraryAccessMode {
      case .unit:
        if memberScope {
          return "internal"
        } else {
          return nil // internal
        }
      case .clients:
        return "public"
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
    let readonly = noSetter ? "readonly " : ""
    return "\(access)\(readonly)\(type) \(name);"
  }

  static func caseReference(name: String, type: String, simple: Bool, ignoringValue: Bool) -> String {
    if simple {
      return "\(type).\(name)"
    } else {
      if ignoringValue {
        return "\(type).\(name)"
      } else {
        return "new \(type).\(name)()"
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
    if simple {
      return "\(name),"
    } else {
      var result: [String] = [
        "\(indent)internal sealed class \(name) : \(parentType)",
        "\(indent){",
      ]
      let parameter: String
      let implementation: String
      if let contents = contents {
        result.append(contentsOf: [
          "\(indent)\(indent)internal readonly \(contents) Value;",
        ])
        parameter = "\(contents) value"
        implementation = " this.Value = value; "
      } else {
        parameter = ""
        implementation = ""
      }
      result.append(contentsOf: [
        "\(indent)\(indent)internal \(name)(\(parameter)) : base() {\(implementation)}",
        "\(indent)}"
      ])
      return result.joined(separator: "\n")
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
    return thing.cSharp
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
    if returnValue == emptyReturnTypeForActionType {
      return "Action<\(parameters)>"
    } else {
      if parameters.isEmpty {
        return "Func<\(returnValue)>"
      } else {
        return "Func<\(parameters), \(returnValue)>"
      }
    }
  }
  static func actionReferencePrefix(isVariable: Bool) -> String? {
    return nil
  }

  static var infersConstructors: Bool {
    return false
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
    var result: [String] = [
      "\(access)struct \(name)",
      "{",
    ]
    for component in components {
      result.append("\(indent)\(component)")
    }
    if !components.isEmpty {
      result.append("")
      let constructorAccess = constructorAccessModifier.map({ "\($0) " }) ?? ""
      let constructorParameterList = constructorParameters.joined(separator: ", ")
      result.append(contentsOf: [
       "\(indent)\(constructorAccess)\(name)(\(constructorParameterList))",
       "\(indent){",
      ])
      for setter in constructorSetters {
        result.append("\(indent)\(indent)\(setter)")
      }
      result.append("\(indent)}")
    }
    for member in otherMembers {
      result.append("")
      result.append(member)
    }
    result.append(contentsOf: [
      "}"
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
    if simple {
      var result: [String] = [
        "\(access)enum \(name)",
        "{",
      ]
      for enumerationCase in cases {
        result.append("\(indent)\(enumerationCase)")
      }
      result.append(contentsOf: [
        "}"
      ])
      return result.joined(separator: "\n")
    } else {
      var result: [String] = [
        "\(access)abstract class \(name)",
        "{",
        "\(indent)private \(name)() {}",
        "",
      ]
      for enumerationCase in cases {
        result.append(enumerationCase)
      }
      for member in otherMembers {
        result.append("")
        result.append(member)
      }
      result.append(contentsOf: [
        "}"
      ])
      return result.joined(separator: "\n")
    }
  }

  static func nativeNameDeclaration(of action: ActionIntermediate) -> UnicodeText? {
    return action.nativeNames.cSharp
  }
  static func nativeName(of parameter: ParameterIntermediate) -> String? {
    return parameter.nativeNames.cSharp.map({ String($0) })
  }
  static func nativeLabel(of parameter: ParameterIntermediate, isCreation: Bool) -> String? {
    return nil
  }
  static func nativeImplementation(of action: ActionIntermediate) -> NativeActionImplementationIntermediate? {
    return action.cSharp
  }

  static func parameterDeclaration(label: String?, name: String, type: String, isThrough: Bool) -> String {
    let reference = isThrough ? "ref " : ""
    return "\(reference)\(type) \(name)"
  }
  static func parameterDeclaration(label: String?, name: String, parameters: String, returnValue: String) -> String {
    return "\(actionType(parameters: parameters, returnValue: returnValue)) \(name)"
  }
  static var extensionsUseFirstParameter: Bool {
    return true
  }
  static func constructorSetter(name: String) -> String {
    return "this.\(name) = \(name);"
  }
  static func createInstance(of type: String, parts: String) -> String {
    return "new \(type)(\(parts))"
  }
  static func localStorage(named name: String, ofType type: String, containing contents: String) -> String {
    return ""
  }
  static var needsReferencePreparation: Bool {
    return false
  }
  static func prepareReference(to argument: String, type: String, update: Bool) -> String? {
    return nil
  }
  static func passReference(to argument: String, forwarding: Bool, isAddressee: Bool) -> String {
    return "ref \(argument)"
  }
  static func unpackReference(to argument: String) -> String? {
    return nil
  }
  static func dereference(throughParameter: String, forwarding: Bool) -> String {
    return throughParameter
  }

  static var emptyReturnType: String? {
    return emptyReturnTypeForActionType
  }
  static var emptyReturnTypeForActionType: String {
    return "void"
  }
  static func returnSection(with returnValue: String, isProperty: Bool) -> String? {
    return returnValue
  }
  static func signature(callSection: UnicodeText, returnSection: UnicodeText) -> UnicodeText {
    return "\(returnSection) \(callSection)"
  }

  static var needsForwardDeclarations: Bool { false }
  static func forwardActionDeclaration(name: String, parameters: String, returnSection: String?) -> String? {
    return nil
  }

  static func coverageRegistration(index: Int) -> String {
    return "Coverage.Register(\(index));"
  }

  static func statement(expression: String) -> String {
    return expression.appending(";")
  }
  static func deadEnd() -> String {
    "Environment.FailFast(null); throw new Exception();"
  }
  static func returnDelayStorage(type: String?) -> String {
    if let type = type {
      return "\(type) returnValue = "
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
    return nil
  }
  static var actionContinuationKeyword: String? {
    return nil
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
    let access = isOverride ? "public " : accessModifier.map({ "\($0) " }) ?? "internal "
    let override = isOverride ? "override " : ""
    var isVirtualEquals = false
    var adjustedParameters = parameters
    if isOverride && name == "Equals" {
      isVirtualEquals = true
      adjustedParameters = "object other"
    }
    let staticKeyword = isAbsorbedMember && !isStatic ? "" : "static "
    if extendsFirstParameter,
      adjustedParameters.starts(with: "ref ") {
      adjustedParameters.removeFirst(4)
    }
    let thisKeyword = extendsFirstParameter ? "this " : ""
    let parametersSection = propertyInstead ? "" : "(\(thisKeyword)\(adjustedParameters))"
    var result: [String] = []
    if !isAbsorbedMember {
      result.append(contentsOf: [
        "static partial class Global",
        "{",
        "",
      ])
    }
    result.append(contentsOf: [
      "\(indent)\(access)\(override)\(staticKeyword)\(returnSection!) \(name)\(parametersSection)",
      "\(indent){",
    ])
    var extraIndent = ""
    if propertyInstead {
      result.append(contentsOf: [
        "\(indent)\(indent)get",
        "\(indent)\(indent){",
      ])
      extraIndent = indent
    }
    if isVirtualEquals {
      result.append(contentsOf: [
        "\(indent)\(indent)if (!(other is \(parentType!)))",
        "\(indent)\(indent){",
        "\(indent)\(indent)\(indent)return false;",
        "\(indent)\(indent)}",
        "\(indent)\(indent)\(parentType!) obj = (\(parentType!))other;",
        "\(indent)\(indent)return this.Equals(obj);",
        "\(indent)}",
        "",
        "\(indent)\(access)\(staticKeyword)\(returnSection!) \(name)(\(parameters))",
        "\(indent){",
      ])
    }
    if let coverage = coverageRegistration {
      result.append(coverage)
    }
    for statement in implementation {
      result.append(contentsOf: [
        "\(indent)\(extraIndent)\(statement)",
      ])
    }
    if propertyInstead {
      result.append(contentsOf: [
        "\(indent)\(indent)}",
      ])
    }
    result.append(contentsOf: [
      "\(indent)}",
    ])
    if isVirtualEquals {
      result.append(contentsOf: [
        "",
        "\(indent)\(access)static \(returnSection!) operator ==(\(parentType!) first, \(parentType!) second)",
        "\(indent){",
        "\(indent)\(indent)return first.Equals(second);",
        "\(indent)}",
        "",
        "\(indent)\(access)static \(returnSection!) operator !=(\(parentType!) first, \(parentType!) second)",
        "\(indent){",
        "\(indent)\(indent)return !(first == second);",
        "\(indent)}",
      ])
    }
    if !isAbsorbedMember {
      result.append(contentsOf: [
        "}",
      ])
    }
    return UniqueDeclaration(
      full: (extractedDeclarations + result).joined(separator: "\n"),
      uniquenessDefinition: result.joined(separator: "\n")
    )
  }
  static var needsFunctionLiteralsExtracted: Bool {
    return false
  }
  static var needsFunctionLiteralsWithThroughParametersExtracted: Bool {
    return true
  }
  static func functionLiteral(
    assignedName: String?,
    parameters: String,
    parameterTypes: String,
    returnType: String?,
    implementation: [String],
    inlined: Bool
  ) -> String {
    let type = actionType(parameters: parameterTypes, returnValue: returnType ?? emptyReturnTypeForActionType)
    var closure = [
      "new \(type)((\(parameters)) =>",
      "{",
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
  static let staticEvaluationEliminationPrefixes: [String] = [
    // These should be handled at the intermediate stage, but compile‐time evaluation is not available yet.
    // Until then, these replacements are required in order to evade compiler warnings.
    "if (false) {",
  ]

  static var fileSettings: String? {
    return "using static Global;"
  }
  static func statementImporting(_ importTarget: String, condition: String?) -> String {
    let using = "using \(importTarget);"
    if let condition = condition {
      return [
        "#if \(condition)",
        "\(indent)\(using)",
        "#endif",
      ].joined(separator: "\n")
    } else {
      return using
    }
  }

  static let preexistingNativeRequirements: Set<String> = []
  static func isAlgorithmicallyPreexistingNativeRequirement(source: String) -> Bool {
    return false
  }
  static let nativeRequirementsRequiringAdjustment: [String: String] = [:]

  static var importsNeededByDeadEnd: Set<ImportIntermediate> {
    return Set([
      "System",
    ].lazy.map { ImportIntermediate(name: $0) })
  }
  static var importsNeededByTestScaffolding: Set<ImportIntermediate> {
    return Set([
      "System",
      "System.Collections.Generic",
      "System.Linq",
    ].lazy.map { ImportIntermediate(name: $0) })
  }

  static var currentTestVariableFile: String {
    return "CurrentTest"
  }
  static var currentTestVariable: String {
    return [
      "static class CurrentTest",
      "{",
      "\(indent)internal static int Test;",
      "}",
    ].joined(separator: "\n")
  }

  static var coverageRegionIndexFile: String {
    return "Coverage"
  }
  static func coverageRegionIndex(regions: [String]) -> [String] {
    // Due to compiler limits on string literals (and resourses not having been implemented yet),
    // code is only aware of the indices and humans must look up legible identifiers by index in the source.
    var result: [String] = [
      "static class Coverage",
      "{",
      "\(indent)internal static List<int> Regions = new List<int>",
      "\(indent){",
    ]
    for (index, region) in regions.enumerated() {
      result.append("\(indent)\(indent)\(index), // \(region)")
    }
    result.append(contentsOf: [
      "\(indent)};",
    ])
    return result
  }

  static var registerCoverageAction: [String] {
    return [
      "\(indent)internal static void Register(int index)",
      "\(indent){",
      "\(indent)\(indent)Coverage.Regions[index] = -1;",
      "\(indent)}",
      "}",
    ]
  }
  static var verificationScaffoldingFile: String {
    return "Assert"
  }
  static var verificationScaffolding: [String]? {
    return [
      "static partial class Global",
      "{",
      "",
      "\(indent)static void Assert(bool condition, string message)",
      "\(indent){",
      "\(indent)\(indent)if (!condition)",
      "\(indent)\(indent){",
      "\(indent)\(indent)\(indent)Console.WriteLine(message);",
      "\(indent)\(indent)\(indent)Environment.Exit(1);",
      "\(indent)\(indent)}",
      "\(indent)}",
      "}",
    ]
  }
  static func register(test: String, ordinal: Int) -> String {
    // Due to compiler limits on string literals (and resourses not having been implemented yet),
    // code is only aware of the line numbers and humans must look up legible identifiers in the source.
    return "CurrentTest.Test = \(ordinal); // \(test)"
  }

  static var testSummaryFile: String {
    return "Test"
  }
  static func testSummary(testCalls: [String]) -> [String] {
    var result = [
      "static partial class Global",
      "{",
      "",
      "\(indent)internal static void Test()",
      "\(indent){",
    ]
    for test in testCalls {
      result.append(contentsOf: [
        "\(indent)\(test)"
      ])
    }
    result.append(contentsOf: [
      "\(indent)\(indent)bool anyRemaining = false;",
      "\(indent)\(indent)foreach (int region in Coverage.Regions)",
      "\(indent)\(indent){",
      "\(indent)\(indent)\(indent)if (region != -1)",
      "\(indent)\(indent)\(indent){",
      "\(indent)\(indent)\(indent)\(indent)Console.WriteLine(region);",
      "\(indent)\(indent)\(indent)\(indent)anyRemaining = true;",
      "\(indent)\(indent)\(indent)}",
      "\(indent)\(indent)}",
      "\(indent)\(indent)Assert(!anyRemaining, \u{22}\u{22});",
      "\(indent)}",
      "}",
    ])
    return result
  }

  static var testEntryPointFile: String {
    return "Test"
  }
  static func testEntryPoint() -> [String]? {
    return [
      "class Test",
      "{",
      "\(indent)static void Main()",
      "\(indent){",
      "\(indent)\(indent)Test();",
      "\(indent)}",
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
    return []
  }
  static var sourceFileExtension: String {
    return "cs"
  }

  static func createOtherProjectContainerFiles(
    projectDirectory: inout Cache,
    mode: CompilationMode,
    libraryName: String
  ) throws {
    try projectDirectory.update(
      ["Project.csproj"],
      to: ([
        "<Project Sdk=\u{22}Microsoft.NET.Sdk\u{22}>",
        "  <PropertyGroup>",
        "    <OutputType>Exe</OutputType>",
        "    <TargetFrameworks>net48;netcoreapp2.0;net6.0</TargetFrameworks>",
        "    <CheckEolTargetFramework>false</CheckEolTargetFramework>",
        "    <RuntimeIdentifier>win-x86</RuntimeIdentifier>",
        "    <SelfContained>true</SelfContained>",
        "  </PropertyGroup>",
        "</Project>",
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
    return "get "
  }
  static var initializerSuffix: UnicodeText? {
    return nil
  }
  static var initializerName: UnicodeText {
    return ""
  }
}
