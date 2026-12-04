import Foundation

import Saying

protocol Platform {
  // Miscellaneous
  static var directoryName: String { get }
  static var ignoredDirectories: Set<[String]> { get }
  static var indent: String { get }
  static var fileSizeLimit: Int? { get }
  static var fileNameLengthLimit: Int? { get }

  // Identifiers
  static var allowsAllUnicodeIdentifiers: Bool { get }
  static var allowedIdentifierStartGeneralCategories: Set<Unicode.GeneralCategory> { get }
  static var allowedIdentifierStartCharacterPoints: [UInt32] { get }
  static var additionalAllowedIdentifierContinuationGeneralCategories: Set<Unicode.GeneralCategory> { get }
  static var additionalAllowedIdentifierContinuationCharacterPoints: [UInt32] { get }
  static var disallowedStringLiteralPoints: [UInt32] { get }
  static var _allowedIdentifierStartCharactersCache: Set<Unicode.Scalar>? { get set }
  static var _allowedIdentifierContinuationCharactersCache: Set<Unicode.Scalar>? { get set }
  static var _disallowedStringLiteralCharactersCache: Set<Unicode.Scalar>? { get set }
  static var reservedIdentifiers: Set<UnicodeText> { get }
  static var identifierLengthLimit: Int? { get }
  static func escapeForStringLiteral(character: Unicode.Scalar) -> String
  static func literal(scalars: String, escaped: String) -> String
  static func literal(scalar: Unicode.Scalar) -> String
  static func literal(number: String, typeNames: Set<UnicodeText>) -> String
  static func literal(byte: String) -> String
  static func literal(unicodeScalarNumericalValue: String) -> String
  static func listStart(listType: String, entryType: String) -> String
  static func listEnd(listType: String, numberOfEntries: Int) -> String
  static func numberedParameter(position: Int, type: String?) -> String

  // Access
  static func accessModifier(
    for access: AccessIntermediate,
    memberScope: Bool,
    mode: CompilationMode
  ) -> String?

  // Parts
  static func partDeclaration(
    name: String,
    type: String,
    accessModifier: String?,
    noSetter: Bool
  ) -> String

  // Cases
  static func caseReference(name: String, type: String, simple: Bool, ignoringValue: Bool) -> String
  static func caseDeclaration(
    name: String,
    contents: String?,
    index: Int,
    simple: Bool,
    parentType: String
  ) -> String
  static var needsSeparateCaseStorage: Bool { get }
  static func caseStorageDeclaration(
    name: String,
    contents: String,
    parentType: String
  ) -> String?

  // Things
  static var isTyped: Bool { get }
  static func nativeNameDeclaration(of thing: Thing) -> UnicodeText?
  static func nativeType(of thing: Thing) -> NativeThingImplementationIntermediate?
  static func repair(compoundNativeType: String) -> String
  static func actionType(parameters: String, returnValue: String) -> String
  static func actionReferencePrefix(isVariable: Bool) -> String?
  static var infersConstructors: Bool { get }
  static func detachDeclaration(
    name: String,
    copyOld: String,
    releaseOld: String
  ) -> String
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
  ) -> String?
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
  ) -> String
  static func synthesizedHold(on thing: String) -> NativeActionExpressionIntermediate?
  static func synthesizedRelease(of thing: String) -> NativeActionExpressionIntermediate?
  static func synthesizedCopy(of thing: String) -> NativeActionExpressionIntermediate?
  static func synthesizedDetachment(from thing: String) -> NativeActionExpressionIntermediate?

  // Actions
  static func nativeNameDeclaration(of action: ActionIntermediate) -> UnicodeText?
  static func nativeName(of parameter: ParameterIntermediate) -> String?
  static func nativeLabel(of parameter: ParameterIntermediate, isCreation: Bool) -> String?
  static func nativeImplementation(of action: ActionIntermediate) -> NativeActionImplementationIntermediate?
  static func parameterDeclaration(label: String?, name: String, type: String, isThrough: Bool) -> String
  static func parameterDeclaration(label: String?, name: String, parameters: String, returnValue: String) -> String
  static var extensionsUseFirstParameter: Bool { get }
  static func createInstance(of type: String, parts: String) -> String
  static func constructorSetter(name: String) -> String
  static func localStorage(named name: String, ofType type: String, containing contents: String) -> String
  static var needsReferencePreparation: Bool { get }
  static func prepareReference(to argument: String, type: String, update: Bool) -> String?
  static func passReference(to argument: String, forwarding: Bool, isAddressee: Bool) -> String
  static func unpackReference(to argument: String) -> String?
  static func dereference(throughParameter: String, forwarding: Bool) -> String
  static var emptyReturnType: String? { get }
  static var emptyReturnTypeForActionType: String { get }
  static func returnSection(with returnValue: String, isProperty: Bool) -> String?
  static func signature(callSection: UnicodeText, returnSection: UnicodeText) -> UnicodeText
  static var needsForwardDeclarations: Bool { get }
  static func forwardActionDeclaration(
    name: String,
    parameters: String,
    returnSection: String?
  ) -> String?
  static func coverageRegistration(index: Int) -> String
  static func statement(expression: String) -> String
  static func deadEnd() -> String
  static func returnDelayStorage(type: String?) -> String
  static var delayedReturn: String { get }
  static var functionImplementationSizeLimit: Int? { get }
  static var localConstantKeyword: String? { get }
  static var actionContinuationKeyword: String? { get }
  static func parameter(toContinueLocal local: String) -> String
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
  ) -> UniqueDeclaration
  static var needsFunctionLiteralsExtracted: Bool { get }
  static var needsFunctionLiteralsWithThroughParametersExtracted: Bool { get }
  static func functionLiteral(
    assignedName: String?,
    parameters: String,
    parameterTypes: String,
    returnType: String?,
    implementation: [String],
    inlined: Bool
  ) -> String
  static func wrap(
    passedFunction: String,
    rearrangingParametersFrom fromOutside: String,
    to forFurtherIn: String,
    wrapperName: String?,
    returnType: String?
  ) -> String
  static var staticEvaluations: [String: String] { get }
  static var staticEvaluationEliminationPrefixes: [String] { get }

  // Imports
  static var fileSettings: String? { get }
  static func statementImporting(_ importTarget: String, condition: String?) -> String

  // Native Requirements
  static var preexistingNativeRequirements: Set<String> { get }
  static func isAlgorithmicallyPreexistingNativeRequirement(source: String) -> Bool
  static var nativeRequirementsRequiringAdjustment: [String: String] { get }

  // Module
  static var importsNeededByDeadEnd: Set<ImportIntermediate> { get }
  static var importsNeededByTestScaffolding: Set<ImportIntermediate> { get }
  static var currentTestVariableFile: String { get }
  static var currentTestVariable: String { get }
  static var coverageRegionIndexFile: String { get }
  static func coverageRegionIndex(regions: [String]) -> [String]
  static var registerCoverageAction: [String] { get }
  static var verificationScaffoldingFile: String { get }
  static var verificationScaffolding: [String]? { get }
  static func register(test: String, ordinal: Int) -> String
  static var testSummaryFile: String { get }
  static func testSummary(testCalls: [String]) -> [String]

  // Package
  static var testEntryPointFile: String { get }
  static func testEntryPoint() -> [String]?
  static var supportsMultiFileMode: Bool { get }
  static func mainSourceFileName(libraryName: String) -> String
  static func sourceSubdirectory(mode: CompilationMode, libraryName: String) -> [String]
  static var sourceFileExtension: String { get }
  static func postprocessFileSplit(_ file: String) -> String
  static func createOtherProjectContainerFiles(
    projectDirectory: inout Cache,
    mode: CompilationMode, libraryName: String
  ) throws

  // Saying
  static var usesSnakeCase: Bool { get }
  static var permitsParameterLabels: Bool { get }
  static var permitsOverloads: Bool { get }
  static var emptyParameterLabel: UnicodeText { get }
  static var parameterLabelSuffix: UnicodeText { get }
  static var memberPrefix: UnicodeText? { get }
  static var staticMemberInfix: UnicodeText? { get }
  static var staticMemberInferredType: UnicodeText? { get }
  static var overridePrefix: UnicodeText? { get }
  static var variablePrefix: UnicodeText? { get }
  static var initializerSuffix: UnicodeText? { get }
  static var initializerName: UnicodeText { get }
}

func existsForAnyPlatform<T>(
  c: T?,
  cSharp: T?,
  javaScript: T?,
  kotlin: T?,
  swift: T?
) -> Bool {
  return c ?? cSharp ?? javaScript ?? kotlin ?? swift != nil
}

func impossibleOnAnyPlatform(
  c: NativeActionImplementationIntermediate?,
  cSharp: NativeActionImplementationIntermediate?,
  javaScript: NativeActionImplementationIntermediate?,
  kotlin: NativeActionImplementationIntermediate?,
  swift: NativeActionImplementationIntermediate?
) -> Bool {
  for native in [c, cSharp, javaScript, kotlin, swift] {
    if native?.expression.textComponents == [""] {
      return true
    }
  }
  return false
}

extension Platform {

  static func filterUnsafe(characters: [UInt32]) -> Set<Unicode.Scalar> {
    return Set(
      characters.lazy.compactMap({ value in
        guard let scalar = Unicode.Scalar(value),
          !scalar.isVulnerableToNormalization else {
          return nil
        }
        return scalar
      })
    )
  }
  static var allowedIdentifierStartCharacters: Set<Unicode.Scalar> {
    return compute({
      return filterUnsafe(characters: allowedIdentifierStartCharacterPoints)
    }, cachingIn: &_allowedIdentifierStartCharactersCache)
  }
  static var allowedIdentifierContinuationCharacters: Set<Unicode.Scalar> {
    return compute({
      allowedIdentifierStartCharacters.union(
        filterUnsafe(characters: additionalAllowedIdentifierContinuationCharacterPoints)
      )
    }, cachingIn: &_allowedIdentifierContinuationCharactersCache)
  }
  static var disallowedStringLiteralCharacters: Set<Unicode.Scalar> {
    return compute({
      return Set(
        disallowedStringLiteralPoints
          .lazy.compactMap({ Unicode.Scalar($0) })
      )
    }, cachingIn: &_disallowedStringLiteralCharactersCache)
  }
  static func allowedAsIdentifierStart(_ scalar: Unicode.Scalar) -> Bool {
    return (allowedIdentifierStartCharacters.contains(scalar))
    ||
    (
      (
        (allowsAllUnicodeIdentifiers && scalar.properties.isIDStart)
        ||
        (allowedIdentifierStartGeneralCategories.contains(scalar.properties.generalCategory))
      )
      &&
      (!scalar.isVulnerableToNormalization)
    )
  }
  static func allowedAsIdentifierContinuation(_ scalar: Unicode.Scalar) -> Bool {
    return (allowedIdentifierContinuationCharacters.contains(scalar))
    ||
    (
      (
        (allowsAllUnicodeIdentifiers && scalar.properties.isIDContinue)
        ||
        (
          allowedIdentifierStartGeneralCategories.contains(scalar.properties.generalCategory)
          ||
          additionalAllowedIdentifierContinuationGeneralCategories.contains(scalar.properties.generalCategory)
        )
      )
      &&
      (!scalar.isVulnerableToNormalization)
    )
  }
  static func disallowedInStringLiterals(_ scalar: Unicode.Scalar) -> Bool {
    return disallowedStringLiteralCharacters.contains(scalar)
    || Character(scalar).isNewline
    || scalar.isVulnerableToNormalization
  }

  static func fixedLengthHexadecimal(for scalar: Unicode.Scalar) -> String {
    var result = String(scalar.value, radix: 16, uppercase: true)
    let fixedLength = 4
    assert(result.count <= fixedLength, "Sanitized scalar hexadecimal length exeeded. (\(result))")
    while result.count < fixedLength {
      result = "0\(result)"
    }
    return result
  }
  static func sanitize(identifier: UnicodeText, leading: Bool, entire: Bool) -> String {
    var result: String = identifier.lazy
      .map({ allowedAsIdentifierContinuation($0) && $0 != "_" ? "\($0)" : "_\(fixedLengthHexadecimal(for: $0))" })
      .joined()
    if leading,
      let first = result.unicodeScalars.first,
      !allowedAsIdentifierStart(first) {
      result.unicodeScalars.removeFirst()
      result = "_\(fixedLengthHexadecimal(for: first))\(result)"
    }
    if entire && reservedIdentifiers.contains(UnicodeText(result)) {
      let last = result.unicodeScalars.removeLast()
      result.append(contentsOf: "_\(fixedLengthHexadecimal(for: last))")
    }
    return result
  }

  static func capLengthOf(identifier: String, index: inout [String: [String: Int]]) -> String {
    guard let limit = identifierLengthLimit,
      identifier.unicodeScalars.count > limit else {
      return identifier
    }
    let truncated = String(String.UnicodeScalarView(identifier.unicodeScalars.prefix(limit)))
    let disambiguator: Int
    if let cached = index[truncated, default: [:]][identifier] {
      disambiguator = cached
    } else {
      disambiguator = index[truncated, default: [:]].count
      index[truncated, default: [:]][identifier] = disambiguator
    }
    return truncated + String(disambiguator, radix: 10)
  }

  static func sanitize(stringLiteral: UnicodeText) -> String {
    return sanitize(stringLiteral: String(stringLiteral))
  }
  static func sanitize(stringLiteral: String) -> String {
    return stringLiteral.unicodeScalars.lazy
      .map({ !disallowedInStringLiterals($0) ? "\($0)" : escapeForStringLiteral(character: $0) })
      .joined()
  }

  static func parenthesizeIfComplex(argument: String) -> String {
    var parenthesisDepth = 0
    var bracketDepth = 0
    var braceDepth = 0
    var insideQuotes = false
    for scalar in argument.unicodeScalars {
      switch scalar {
      case "(":
        parenthesisDepth += 1
      case ")":
        parenthesisDepth -= 1
      case "[":
        bracketDepth += 1
      case "]":
        bracketDepth -= 1
      case "{":
        braceDepth += 1
      case "}":
        braceDepth -= 1
      case "\u{22}":
        insideQuotes.toggle()
      default:
        if parenthesisDepth == 0,
          bracketDepth == 0,
          braceDepth == 0,
          !insideQuotes,
          !allowedAsIdentifierContinuation(scalar),
          scalar != "." {
          return "(\(argument))"
        }
      }
    }
    return argument
  }

  static func reindent(_ source: String, by indentation: Int) -> String {
    let insert = String(repeating: indent, count: indentation)
    return source
      .components(separatedBy: "\n")
      .map({ "\(insert)\($0)" })
      .joined(separator: "\n")
  }

  static func branchedCompilation(
    condition: String?,
    nativeRequirements: String?,
    declaration: String?
  ) -> String? {
    if let condition = condition {
      let indentedNativeRequirements = nativeRequirements.map({ reindent($0, by: 1) })
      let indentedDeclaration = declaration.map({ reindent($0, by: 1) })
      var result: [String] = []
      if let requirements = indentedNativeRequirements {
        result.append(contentsOf: [
          "#if \(condition)",
          requirements,
        ])
        if let declarationToo = indentedDeclaration {
          result.append(contentsOf: [
            "#else",
            declarationToo,
          ])
        }
        result.append(contentsOf: [
          "#endif",
        ])
      } else if let declarationOnly = indentedDeclaration {
        if condition.first == "!" {
          result.append(contentsOf: [
            "#if \(condition.dropFirst())",
          ])
        } else {
          result.append(contentsOf: [
            "#if !\(condition)",
          ])
        }
        result.append(contentsOf: [
          declarationOnly,
          "#endif",
        ])
      }
      return result.isEmpty ? nil : result.joined(separator: "\n")
    } else {
      return declaration
    }
  }

  static func nativeName(
    of thing: Thing,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String? {
    if let identifier = thing.identifier(for: self, referenceLookup: referenceLookup) {
      return String(identifier)
    } else if let native = nativeType(of: thing) {
      return source(
        for: native,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    } else {
      return nil
    }
  }

  static func isSimpleEnumeration(
    _ type: ParsedTypeReference,
    referenceLookup: [ReferenceDictionary]
  ) -> Bool {
    let intermediate: Thing
    switch type {
    case .simple(let simple):
      intermediate = referenceLookup.lookupThing(simple.identifier, components: [])!
    case .compound(let identifier, let components):
      intermediate = referenceLookup.lookupThing(
        identifier.name(),
        components: components.map({ $0.key })
      )!
    case .action, .statements, .partReference, .enumerationCase:
      return false
    }
    return intermediate.isSimple
  }
  static func source(
    for native: NativeThingImplementationIntermediate,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    var result = ""
    for index in native.textComponents.indices {
      result.append(contentsOf: String(native.textComponents[index]))
      if index != native.textComponents.indices.last {
        let parameter = native.parameters[index]
        var type = source(
          for: parameter.resolvedType!,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
        if parameter.sanitizedForIdentifier {
          type = identifierPrefix(for: type)
        }
        result.append(contentsOf: type)
      }
    }
    return repair(compoundNativeType: result)
  }
  static func sourceForReference(
    to type: Thing,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    if let native = nativeType(of: type) {
      return source(
        for: native,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    } else if let native = nativeName(
      of: type,
      referenceLookup: referenceLookup,
      identifierIndex: &identifierIndex
    ) {
      return native
    } else {
      return capLengthOf(
        identifier: sanitize(
          identifier: type.globallyUniqueIdentifier(referenceLookup: referenceLookup),
          leading: true,
          entire: true
        ),
        index: &identifierIndex
      )
    }
  }
  static func source(
    for type: ParsedTypeReference,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    switch type {
    case .simple(let simple):
      return sourceForReference(
        to: referenceLookup.lookupThing(simple.identifier, components: [])!,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    case .compound(identifier: let identifier, components: let components):
      return sourceForReference(
        to: referenceLookup.lookupThing(
          identifier.name(),
          components: components.map({ $0.key })
        )!,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    case .action(parameters: let actionParameters, returnValue: let actionReturn):
      return actionType(
        parameters: actionParameters
          .map({ thing in
            source(
              for: thing,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            )
          })
          .joined(separator: ", "),
        returnValue:
          actionReturn.map({ thing in
            return source(
              for: thing,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            )
          }) ?? emptyReturnTypeForActionType
      )
    case .statements:
      fatalError("Statements have no platform type.")
    case .partReference(container: let container, identifier: _):
      return source(
        for: container,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    case .enumerationCase(enumeration: let enumeration, identifier: _):
      return source(
        for: enumeration,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    }
  }

  static func identifierPrefix(for type: String) -> String {
    return String(String.UnicodeScalarView(type.unicodeScalars.lazy.filter({ allowedAsIdentifierContinuation($0) })))
  }

  static func nativeName(of action: ActionIntermediate, referenceLookup: [ReferenceDictionary]) -> String? {
    if let baseName = action.baseName(for: self, referenceLookup: referenceLookup) {
      return String(baseName.baseName)
    }
    return nil
  }

  static func nativeIsOverride(action: ActionIntermediate) -> Bool {
    if let name = nativeNameDeclaration(of: action) {
      if let override = overridePrefix {
        return name.starts(with: override)
      }
    }
    return false
  }

  static func nativeIsProperty(action: ActionIntermediate) -> Bool {
    if var name = nativeNameDeclaration(of: action) {
      if let override = overridePrefix,
         name.starts(with: override) {
        name.removeFirst(override.count)
      }
      if let variable = variablePrefix {
        return name.starts(with: variable)
      }
    }
    return false
  }

  static func nativeDeclarationIsInitializer(declaration: UnicodeText) -> Bool {
    let parsableDeclaration = String(declaration)
    if let initializer = initializerSuffix,
       (parsableDeclaration.prefix(upTo: " ") ?? parsableDeclaration[...]).hasSuffix(String(initializer)) {
      return true
    }
    return false
  }
  static func nativeIsInitializer(action: ActionIntermediate) -> Bool {
    if let name = nativeNameDeclaration(of: action) {
      return nativeDeclarationIsInitializer(declaration: name)
    }
    return false
  }

  static func nativeDeclarationIsStaticMember(declaration: UnicodeText) -> Bool {
    if let memberInfix = staticMemberInfix {
      let nameString = String(declaration)
      let upToFirstArgument = nameString.prefix(upTo: "(") ?? nameString[...]
      if upToFirstArgument.contains(String(memberInfix)) {
        return true
      }
    }
    return false
  }

  static func nativeIsMember(action: ActionIntermediate) -> Bool {
    if var name = nativeNameDeclaration(of: action) {
      if let override = overridePrefix,
         name.starts(with: override) {
        name.removeFirst(override.count)
      }
      if let variable = variablePrefix,
         name.starts(with: variable) {
        name.removeFirst(variable.count)
      }
      if let member = memberPrefix,
        name.starts(with: member) {
        return true
      }
      if nativeDeclarationIsInitializer(declaration: name) {
        return true
      }
      if nativeDeclarationIsStaticMember(declaration: name) {
        return true
      }
    }
    return false
  }

  static func nativeIsStaticMember(action: ActionIntermediate) -> Bool {
    if var name = nativeNameDeclaration(of: action) {
      if nativeIsInitializer(action: action) {
        return false
      }

      if let variable = variablePrefix,
         name.starts(with: variable) {
        name.removeFirst(variable.count)
      }
      if nativeDeclarationIsStaticMember(declaration: name) {
        return true
      }
    }
    return false
  }

  static func parentTypeOfStaticMember(nameDeclaration: String) -> String {
    let indicatedTypeSeparator = nameDeclaration.indices
      .first(where: { nameDeclaration[$0...].starts(with: String(staticMemberInfix!)) })!
    return String(nameDeclaration[..<indicatedTypeSeparator])
  }

  static func nativeName(of part: PartIntermediate, referenceLookup: [ReferenceDictionary]) -> String? {
    if let native = nativeImplementation(of: part.accessor),
      native.specifiedInSource {
      let expression: String = native.expression.textComponents.lazy.map({ String($0) }).joined()
      return String(expression.drop(while: { $0 == "." }))
    } else {
      return nil
    }
  }

  static func declaration(
    for enumerationCase: CaseIntermediate,
    index: Int,
    simple: Bool,
    parentType: String,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    let name = sanitize(
      identifier: enumerationCase.names.identifier(),
      leading: true,
      entire: true
    )
    let contents = enumerationCase.contents
      .map({ thing in
        return source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      })
    return caseDeclaration(
      name: name,
      contents: contents,
      index: index,
      simple: simple,
      parentType: parentType
    )
  }
  static func storageDeclaration(
    for enumerationCase: CaseIntermediate,
    parentType: String,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String? {
    if !needsSeparateCaseStorage {
      return nil
    }
    guard let contents = enumerationCase.contents
      .map({ thing in
        return source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      }) else {
      return nil
    }
    let name = sanitize(
      identifier: enumerationCase.names.identifier(),
      leading: true,
      entire: true
    )
    return caseStorageDeclaration(
      name: name,
      contents: contents,
      parentType: parentType
    )
  }
  static func copyOld(
    thing: Thing,
    name: String,
    externalReferenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String? {
    guard thing.requiresCleanUp == true,
      let copy = nativeType(of: thing)?.copy ?? synthesizedCopy(of: name) else {
      return nil
    }
    return apply(
      nativeReferenceCountingAction: copy,
      around: "old",
      referenceLookup: externalReferenceLookup,
      identifierIndex: &identifierIndex
    )
  }
  static func releaseOld(
    thing: Thing,
    name: String,
    externalReferenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String? {
    guard thing.requiresCleanUp == true,
      let release = nativeType(of: thing)?.release ?? synthesizedRelease(of: name) else {
      return nil
    }
    return apply(
      nativeReferenceCountingAction: release,
      around: "old",
      referenceLookup: externalReferenceLookup,
      identifierIndex: &identifierIndex
    )
  }
  static func declaration(
    for thing: Thing,
    externalReferenceLookup: [ReferenceDictionary],
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    relocatedActions: inout Set<String>,
    alreadyHandledPassableWrappers: inout Set<String>,
    alreadyHandledNativeRequirements: inout Set<String>,
    coverageIndex: [UnicodeText: Int],
    anonymousCounter: inout Int,
    modulesToSearchForMembers: [ModuleIntermediate]
  ) -> OutputDeclaration<String>? {
    if !isTyped,
      thing.cases.isEmpty {
      return nil
    }
    var nativeRequirements: String?
    var nativeCondition: String?
    if let native = nativeType(of: thing) {
      var result: [String] = []
      if let required = source(
        for: native.requiredDeclarations,
        referenceLookup: externalReferenceLookup,
        identifierIndex: &identifierIndex,
        alreadyHandled: &alreadyHandledNativeRequirements
      ) {
        result.append(required)
      }
      let name: String = source(
        for: native,
        referenceLookup: externalReferenceLookup,
        identifierIndex: &identifierIndex
      )
      if thing.requiresCleanUp == true {
        if let copy = copyOld(
          thing: thing,
          name: name,
          externalReferenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        ),
          let release = releaseOld(
            thing: thing,
            name: name,
            externalReferenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          ) {
          let detach = detachDeclaration(
            name: name,
            copyOld: copy,
            releaseOld: release
          )
          if alreadyHandledNativeRequirements.insert(detach).inserted {
            result.append(detach)
          }
        }
      }
      nativeRequirements = result.isEmpty ? nil : result.joined(separator: "\n\n")
      if let condition = native.condition {
        nativeCondition = condition
      } else {
        return nativeRequirements.map { declaration in
          return OutputDeclaration(declaration: declaration, idiomaticLocation: name)
        }
      }
    }
    if !isTyped,
      thing.cases.allSatisfy({ enumerationCase in
        return enumerationCase.referenceAction.flatMap({ nativeImplementation(of: $0) }) != nil
      }) {
      return nil
    }

    let name = nativeName(
      of: thing,
      referenceLookup: externalReferenceLookup,
      identifierIndex: &identifierIndex
    ) ?? capLengthOf(
      identifier: sanitize(
        identifier: thing.globallyUniqueIdentifier(referenceLookup: externalReferenceLookup),
        leading: true,
        entire: true
      ),
      index: &identifierIndex
    )
    let access = accessModifier(
      for: thing.access,
      memberScope: false,
      mode: mode
    )
    var members: [String] = []
    var handledActionDeclarations: Set<String> = []
    for module in modulesToSearchForMembers {
      let referenceLookup = externalReferenceLookup + [module.referenceDictionary]
      var typeNameCache: [TypeReference: String] = [:]
      for copyReducing in module.referenceDictionary.allActions(
        filter: { copyReducing in
          let action = copyReducing.value
          if !action.isCreation,
             nativeIsMember(action: action) {
            let typeToCompare: ParsedTypeReference
            if nativeIsInitializer(action: action) {
              typeToCompare = action.returnValue!
            } else {
              let nameDeclaration = nativeNameDeclaration(of: action)!
              if nativeIsStaticMember(action: action) {
                let parentType = parentTypeOfStaticMember(nameDeclaration: String(nameDeclaration))
                if parentType == staticMemberInferredType.map({ String($0) }) {
                  typeToCompare = action.returnValue!
                } else {
                  if parentType == name {
                    return true
                  } else {
                    return false
                  }
                }
              } else {
                typeToCompare = action.parameters.ordered(for: nameDeclaration).first!.type
              }
            }
            if name == compute(
              {
                return source(
                  for: typeToCompare,
                  referenceLookup: referenceLookup,
                  identifierIndex: &identifierIndex
                )
              },
              cachingIn: &typeNameCache[typeToCompare.key]
            ) {
              return true
            }
          }
          return false
        },
        sorted: true
      ) {
        let action = copyReducing.value
        if let declaration = self.declaration(
          for: action,
          externalReferenceLookup: referenceLookup,
          mode: mode,
          identifierIndex: &identifierIndex,
          isAbsorbedMember: true,
          hasBeenRelocated: false,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          alreadyHandledNativeRequirements: &alreadyHandledNativeRequirements,
          coverageIndex: coverageIndex,
          anonymousCounter: &anonymousCounter
        ) {
          if handledActionDeclarations.insert(declaration.declaration.uniquenessDefinition).inserted {
            relocatedActions.insert(String(action.globallyUniqueIdentifier(referenceLookup: referenceLookup)))
            members.append(declaration.declaration.full)
          }
        }
      }
    }
    let constructedDeclaration: String?
    if thing.cases.isEmpty {
      let components = thing.parts.map({ part in
        let name = nativeName(of: part, referenceLookup: externalReferenceLookup) ?? sanitize(
          identifier: part.names.identifier(),
          leading: true,
          entire: true
        )
        let type = source(
          for: part.contents,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
        let access = accessModifier(
          for: part.readAccess,
          memberScope: true,
          mode: mode
        )
        return partDeclaration(
          name: name,
          type: type,
          accessModifier: access,
          noSetter: part.writeAccess == .nowhere
        )
      })
      let specifiedConstructor = externalReferenceLookup.lookupCreation(of: thing)
      let constructorParameters: [String]
      if let specified = specifiedConstructor {
        let orderIdentifier = nativeNameDeclaration(of: specified) ?? specified.names.identifier()
        constructorParameters = specified.parameters.ordered(for: orderIdentifier).map({ parameter in
          return source(
            for: parameter,
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          )
        })
      } else {
        constructorParameters = thing.parts.map({ part in
          let name = nativeName(of: part, referenceLookup: externalReferenceLookup) ?? sanitize(
            identifier: part.names.identifier(),
            leading: true,
            entire: true
          )
          let type = source(
            for: part.contents,
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          )
          return parameterDeclaration(label: nil, name: name, type: type, isThrough: false)
        })
      }
      let constructorAccess = accessModifier(
        for: specifiedConstructor?.access ?? .file,
        memberScope: true,
        mode: mode
      )
      let constructorSetters = thing.parts.map({ part in
        let name = nativeName(of: part, referenceLookup: externalReferenceLookup) ?? sanitize(
          identifier: part.names.identifier(),
          leading: true,
          entire: true
        )
        return constructorSetter(name: name)
      })
      let componentHolds: [String] = thing.parts.compactMap { part in
        guard let hold = nativeHold(
          on: part.contents,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        ) else {
          return nil
        }
        let partName = sanitize(
          identifier: part.names.identifier(),
          leading: true,
          entire: true
        )
        return apply(
          nativeReferenceCountingAction: hold,
          around: "target.\(partName)",
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
      }
      let componentReleases: [String] = thing.parts.compactMap { part in
        guard let release = nativeRelease(
          of: part.contents,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        ) else {
          return nil
        }
        let partName = sanitize(
          identifier: part.names.identifier(),
          leading: true,
          entire: true
        )
        return apply(
          nativeReferenceCountingAction: release,
          around: "target.\(partName)",
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
      }
      constructedDeclaration = thingDeclaration(
        name: name,
        components: components,
        accessModifier: access,
        constructorParameters: constructorParameters,
        constructorAccessModifier: constructorAccess,
        constructorSetters: constructorSetters,
        otherMembers: members,
        isReferenceCounted: thing.requiresCleanUp == true,
        synthesizeReferenceCounting: thing.requiresCleanUp == true && thing.c?.release == nil,
        componentHolds: componentHolds,
        componentReleases: componentReleases,
        copyOld: copyOld(
          thing: thing,
          name: name,
          externalReferenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        ),
        releaseOld: releaseOld(
          thing: thing,
          name: name,
          externalReferenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
      )
    } else {
      var cases: [String] = []
      var storageCases: [String] = []
      for enumerationCase in thing.cases {
        cases.append(
          declaration(
            for: enumerationCase,
            index: cases.endIndex,
            simple: thing.isSimple,
            parentType: name,
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          )
        )
        if let storage = storageDeclaration(
          for: enumerationCase,
          parentType: name,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        ) {
          storageCases.append(storage)
        }
      }
      var componentReferenceCountingExhaustive = true
      let componentHolds: [(String, String)] = thing.cases.compactMap { enumerationCase in
        guard let contents = enumerationCase.contents,
          let hold = nativeHold(
            on: contents,
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          ) else {
          componentReferenceCountingExhaustive = false
          return nil
        }
        let caseName = sanitize(
          identifier: enumerationCase.names.identifier(),
          leading: true,
          entire: true
        )
        let call = apply(
          nativeReferenceCountingAction: hold,
          around: "target.value.\(name)_case_\(caseName)",
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
        return (caseName, call)
      }
      let componentReleases: [(String, String)] = thing.cases.compactMap { enumerationCase in
        guard let contents = enumerationCase.contents,
          let release = nativeRelease(
            of: contents,
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          ) else {
          return nil
        }
        let caseName = sanitize(
          identifier: enumerationCase.names.identifier(),
          leading: true,
          entire: true
        )
        let call = apply(
          nativeReferenceCountingAction: release,
          around: "target.value.\(name)_case_\(caseName)",
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
        return (caseName, call)
      }
      let copyOld: String? = (thing.requiresCleanUp == true ? synthesizedCopy(of: name) : nil)
        .map { copy in
          apply(
            nativeReferenceCountingAction: copy,
            around: "old",
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          )
        }
      let releaseOld: String? = (thing.requiresCleanUp == true ? synthesizedRelease(of: name) : nil)
        .map { release in
          apply(
            nativeReferenceCountingAction: release,
            around: "old",
            referenceLookup: externalReferenceLookup,
            identifierIndex: &identifierIndex
          )
        }
      constructedDeclaration = enumerationTypeDeclaration(
        name: name,
        cases: cases,
        accessModifier: access,
        simple: thing.isSimple,
        storageCases: storageCases,
        otherMembers: members,
        isReferenceCounted: thing.requiresCleanUp == true,
        synthesizeReferenceCounting: thing.requiresCleanUp == true && thing.c?.release == nil,
        componentHolds: componentHolds,
        componentReleases: componentReleases,
        componentReferenceCountingExhaustive: componentReferenceCountingExhaustive,
        copyOld: copyOld,
        releaseOld: releaseOld
      )
    }
    return branchedCompilation(
      condition: nativeCondition,
      nativeRequirements: nativeRequirements,
      declaration: constructedDeclaration
    ).map { declaration in
      return OutputDeclaration(
        declaration: declaration,
        idiomaticLocation: name
      )
    }
  }

  static func nativeHold(
    on thing: ParsedTypeReference,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> NativeActionExpressionIntermediate? {
    guard let type = referenceLookup.lookupThing(thing.key) else {
      return nil
    }
    if let native = nativeType(of: type) {
      return native.hold
    } else if type.requiresCleanUp == true {
      return synthesizedHold(
        on: source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      )
    } else {
      return nil
    }
  }

  static func nativeRelease(
    of thing: ParsedTypeReference,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> NativeActionExpressionIntermediate? {
    guard let type = referenceLookup.lookupThing(thing.key) else {
      return nil
    }
    if let native = nativeType(of: type) {
      return native.release
    } else if type.requiresCleanUp == true {
      return synthesizedRelease(
        of: source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      )
    } else {
      return nil
    }
  }

  static func nativeCopy(
    of thing: ParsedTypeReference,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> NativeActionExpressionIntermediate? {
    guard let type = referenceLookup.lookupThing(thing.key) else {
      return nil
    }
    if let native = nativeType(of: type) {
      return native.copy
    } else if type.requiresCleanUp == true {
      return synthesizedCopy(
        of: source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      )
    } else {
      return nil
    }
  }

  static func nativeDetachment(
    from thing: ParsedTypeReference,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> NativeActionExpressionIntermediate? {
    guard let type = referenceLookup.lookupThing(thing.key) else {
      return nil
    }
    if type.requiresCleanUp == true {
      return synthesizedDetachment(
        from: source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      )
    } else {
      return nil
    }
  }

  static func apply(
    nativeReferenceCountingAction: NativeActionExpressionIntermediate,
    around wrappedExpression: String,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    var accumulator: String = ""
    for index in nativeReferenceCountingAction.textComponents.indices {
      accumulator.append(contentsOf: String(nativeReferenceCountingAction.textComponents[index]))
      if index != nativeReferenceCountingAction.textComponents.indices.last {
        let parameter = nativeReferenceCountingAction.parameters[index]
        if let type = parameter.typeInstead {
          let typeSource = source(
            for: type,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
          if parameter.sanitizedForIdentifier {
            accumulator.append(contentsOf: identifierPrefix(for: typeSource))
          } else {
            accumulator.append(contentsOf: typeSource)
          }
        } else {
          accumulator.append(wrappedExpression)
        }
      }
    }
    return accumulator
  }

  static func flowCoverageRegistration(
    identifier: () -> UnicodeText?,
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    indentationLevel: Int,
    statements: Array<StatementIntermediate>.SubSequence
  ) -> String? {
    earlyReturnOpportunity = true
    if statements.first?.isDeadEnd != true {
      let indent = String(repeating: self.indent, count: indentationLevel)
      if let resolved = identifier(),
        let index = coverageIndex[resolved] {
        return "\n\(indent)\(self.coverageRegistration(index: index))"
      }
    }
    return nil
  }

  static func call(scalarLiteral: LiteralIntermediate, normalize: Bool) -> String {
    var contents = scalarLiteral.string
    if normalize {
      contents = contents.decomposedStringWithCompatibilityMapping
    }
    return self.literal(scalars: contents, escaped: sanitize(stringLiteral: contents))
  }

  static func call(
    literal: LiteralIntermediate,
    type: Thing,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    isNativeArgument: Bool,
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceUnpacking: inout [String],
    extractedArgumentsForReferenceCounting: inout [String],
    isArgumentExtraction: Bool,
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    isDirectReturn: Bool,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    captures: inout [Capture]?
  ) -> String {
    if let loading = literal.loadingAction(type: type) {
      return call(
        to: loading,
        expectedPassedActionParameters: nil,
        context: context,
        localLookup: localLookup,
        referenceLookup: referenceLookup,
        isNativeArgument: isNativeArgument,
        extractedCoverageRegistrations: &extractedCoverageRegistrations,
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
        extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        isThrough: false,
        isDirectReturn: isDirectReturn,
        cleanUpCode: &cleanUpCode,
        inlineClosure: false,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        normalizeNextNestedLiteral: type.names.contains(LiteralIntermediate.unicodeTextName),
        mode: mode,
        identifierIndex: &identifierIndex,
        captures: &captures
      )
    } else if type.names.contains(LiteralIntermediate.unicodeScalarName) {
      return self.literal(scalar: literal.string.unicodeScalars.first!)
    } else if type.names.contains(LiteralIntermediate.naturalNumberName)
      || type.names.contains(LiteralIntermediate.integerName)
      || type.names.contains(LiteralIntermediate.platformFixedWidthNaturalNumberName)
      || type.names.contains(LiteralIntermediate.platformFixedWidthIntegerName)
      || type.names.contains(LiteralIntermediate.eightBitNaturalNumberName)
      || type.names.contains(LiteralIntermediate.memoryOffsetName) {
      return self.literal(number: literal.string, typeNames: type.names)
    } else if type.names.contains(LiteralIntermediate.byteName) {
      return self.literal(byte: literal.string)
    } else if type.names.contains(LiteralIntermediate.unicodeScalarNumericalValueName) {
      return self.literal(unicodeScalarNumericalValue: literal.string)
    } else {
      return call(scalarLiteral: literal, normalize: normalizeNextNestedLiteral)
    }
  }

  static func callListLiteral(
    literal: ActionUse,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceUnpacking: inout [String],
    extractedArgumentsForReferenceCounting: inout [String],
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    captures: inout [Capture]?
  ) -> String {
    let entries: [String] = literal.arguments.map { entry in
      switch entry {
      case .action(let action):
        return call(
          to: action,
          expectedPassedActionParameters: nil,
          context: context,
          localLookup: localLookup,
          referenceLookup: referenceLookup,
          isNativeArgument: false,
          extractedCoverageRegistrations: &extractedCoverageRegistrations,
          earlyReturnOpportunity: &earlyReturnOpportunity,
          coverageIndex: coverageIndex,
          clashAvoidanceCounter: &clashAvoidanceCounter,
          anonymousCounter: &anonymousCounter,
          extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
          extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
          extractedAnonymousFunctions: &extractedAnonymousFunctions,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          isThrough: false,
          isDirectReturn: false,
          cleanUpCode: &cleanUpCode,
          inlineClosure: false,
          inliningLevel: inliningLevel,
          inliningArguments: inliningArguments,
          normalizeNextNestedLiteral: normalizeNextNestedLiteral,
          mode: mode,
          identifierIndex: &identifierIndex,
          captures: &captures
        )
      case .flow:
        fatalError("Statement entry in list literal.")
      }
    }
    let type = source(
      for: literal.resolvedResultType!!,
      referenceLookup: referenceLookup,
      identifierIndex: &identifierIndex
    )
    let entry = source(
      for: literal.resolvedEntryType!,
      referenceLookup: referenceLookup,
      identifierIndex: &identifierIndex
    )
    let start = listStart(listType: type, entryType: entry)
    let end = listEnd(listType: type, numberOfEntries: entries.count)
    let entryString = entries.joined(separator: ",\n\(indent)")
    return "\(start)\n\(indent)\(entryString)\n\(end)"
  }

  static func modify(
    nativeParameter parameter: inout String,
    accordingTo details: NativeActionImplementationParameter,
    condition: (NativeActionImplementationParameter) -> Bool,
    skipEntirelyIfIrrelevant: Bool = false,
    argument: ActionUse,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]],
    getImplementation: (
      ParsedTypeReference,
      [ReferenceDictionary],
      inout [String: [String: Int]]
    ) -> NativeActionExpressionIntermediate?,
    delayUntilCleanUp: Bool = false,
    cleanUpCode: inout String
  ) {
    if condition(details),
      let partiallyUnwrapped = argument.resolvedResultType,
      let parameterType = partiallyUnwrapped {
      if let implementation = getImplementation(parameterType, referenceLookup, &identifierIndex) {
        let wrapped = apply(
          nativeReferenceCountingAction: implementation,
          around: parameter,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
        if delayUntilCleanUp {
          cleanUpCode.prepend(contentsOf: statement(expression: wrapped) + "\n")
        } else {
          parameter = wrapped
        }
      } else if skipEntirelyIfIrrelevant {
        parameter = ""
      }
    }
  }

  static func resolveExpectedParameterOrder(for action: ActionIntermediate?) -> [ParameterIntermediate]? {
    return action.map { action in
      let outputName = nativeNameDeclaration(of: action) ?? action.names.identifier()
      return action.parameters.ordered(for: outputName)
    }
  }
  static func pass(
    actionLiteral: ActionLiteralIntermediate,
    reference: ActionUse,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]],
    context: ActionIntermediate?,
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    inlined: Bool,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    mode: CompilationMode
  ) -> String {
    guard case .action(let passedActionParameters, let passedActionReturn) = reference.resolvedResultType!! else { fatalError() }
    let parameterTypes = passedActionParameters.map({ thing in
      return source(
        for: thing,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    })
    let parameterTypesList = parameterTypes.joined(separator: ", ")
    var parameterNames = reference.rearrangedParameters.map({ String($0) })
    var parameters = zip(parameterNames, parameterTypes)
      .map({ name, type in
        return parameterDeclaration(label: nil, name: name, type: type, isThrough: false)
      }).joined(separator: ", ")
    let returnType = passedActionReturn.map({ thing in
      return source(
        for: thing,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    })
    var implementation: [String] = []
    if let coverage = flowCoverageRegistration(
      identifier: { actionLiteral.implementation.openingBrace?.location.stableEndLocation() },
      earlyReturnOpportunity: &earlyReturnOpportunity,
      coverageIndex: coverageIndex,
      indentationLevel: 0,
      statements: actionLiteral.implementation.statements[...]
    ) {
      implementation.append(coverage)
    }
    var captures: [Capture]? = needsFunctionLiteralsExtracted
        || needsFunctionLiteralsWithThroughParametersExtracted
      ? [] : nil
    implementation.append(
      contentsOf: source(
        for: actionLiteral.implementation.statements,
        context: context,
        localLookup: localLookup
          + [
            actionLiteral.parameterDictionary(
              rearrangedParameters: reference.rearrangedParameters,
              explicitSignature: reference.explicitResultType!,
              referenceLookup: referenceLookup
            )
          ],
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        referenceLookup: referenceLookup,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        mode: mode,
        identifierIndex: &identifierIndex,
        indentationLevel: 0,
        captures: &captures
      )
    )
    captures?.removeAll(where: { parameterNames.contains($0.name) })
    if needsFunctionLiteralsExtracted
      || (
        needsFunctionLiteralsWithThroughParametersExtracted
          && (captures ?? []).contains(where: { $0.isThroughParameter })
      ) {
      for capture in captures ?? [] {
        let parameter = parameterDeclaration(
          label: nil,
          name: capture.name,
          type: capture.type,
          isThrough: capture.isThroughParameter
        )
        if parameters.isEmpty {
          parameters = parameter
        } else {
          parameters.append(contentsOf: ", \(parameter)")
        }
        if capture.isThroughParameter {
          parameterNames.append(
            passReference(to: capture.name, forwarding: true, isAddressee: false)
          )
        } else {
          parameterNames.append(capture.name)
        }
      }
      anonymousCounter += 1
      let extractedName = "anonymous_\(anonymousCounter)"
      extractedAnonymousFunctions.append(
        actionDeclaration(
          name: extractedName,
          parameters: parameters,
          returnSection: returnSection(with: returnType ?? emptyReturnType!, isProperty: false),
          accessModifier: nil,
          coverageRegistration: nil,
          implementation: implementation,
          parentType: nil,
          extendsFirstParameter: false,
          isStatic: false,
          isMutating: false,
          isAbsorbedMember: false,
          isOverride: false,
          propertyInstead: false,
          initializerInstead: false,
          extractedDeclarations: []
        ).full
      )
      var result = extractedName
      if inlined {
        result.append("(\(parameterNames.joined(separator: ", ")))")
      }
      return result
    } else {
      if inlined,
        implementation.dropFirst().isEmpty,
        var line = implementation.first,
        line.starts(with: "return ") {
        line.removeFirst(7)
        if line.last == ";" {
          line.removeLast()
        }
        return line
      } else {
        var literal = functionLiteral(
          assignedName: nil,
          parameters: parameters,
          parameterTypes: parameterTypesList,
          returnType: returnType,
          implementation: implementation,
          inlined: inlined
        )
        if inlined {
          literal.append("()")
        }
        return literal
      }
    }
  }
  static func rearrangeParametersIfNecessary(
    actionTypeParameters: [ParsedTypeReference],
    actionTypeReturn: ParsedTypeReference?,
    rearrangementList: [UnicodeText],
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]],
    lookupActionOutputName: () -> UnicodeText?,
    lookupCallOrder: (UnicodeText?) -> [UnicodeText],
    lookupCallParameterTypes: (UnicodeText?) -> [ParsedTypeReference],
    expectedPassedActionParameters: [ParameterIntermediate],
    anonymousCounter: inout Int,
    extractedAnonymousFunctions: inout [String],
    directPass: (inout Int, inout [String], inout [String: [String: Int]]) -> String,
    wrappedNode: (inout Int, inout [String], inout [String: [String: Int]]) -> String
  ) -> String {
    if actionTypeParameters.count <= 1 {
      return directPass(&anonymousCounter, &extractedAnonymousFunctions, &identifierIndex)
    } else {
      if !rearrangementList.isEmpty {
        let actionOutputName = lookupActionOutputName()
        let callOrder = lookupCallOrder(actionOutputName)
        let reordering = expectedPassedActionParameters.map({ parameter in
          return callOrder.firstIndex(where: { parameter.names.contains($0) })!
        })
        let sorted = reordering.sorted()
        if reordering == sorted {
          return directPass(&anonymousCounter, &extractedAnonymousFunctions, &identifierIndex)
        } else {
          let fromParameterTypes = lookupCallParameterTypes(actionOutputName)
          let from = sorted.map({ index in
            return numberedParameter(
              position: index + 1,
              type: source(
                for: fromParameterTypes[index],
                referenceLookup: referenceLookup,
                identifierIndex: &identifierIndex
              )
            )
          }).joined(separator: ", ")
          let to = reordering.map({ numberedParameter(position: $0 + 1, type: nil) }).joined(separator: ", ")
          let returnType = actionTypeReturn.map({ thing in
            return source(
              for: thing,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            )
          })
          if needsFunctionLiteralsExtracted {
            anonymousCounter += 1
            let wrapperName = "anonymous_\(anonymousCounter)"
            extractedAnonymousFunctions.append(
              wrap(
                passedFunction: wrappedNode(&anonymousCounter, &extractedAnonymousFunctions, &identifierIndex),
                rearrangingParametersFrom: from,
                to: to,
                wrapperName: wrapperName,
                returnType: returnType
              )
            )
            return wrapperName
          } else {
            return wrap(
              passedFunction: wrappedNode(&anonymousCounter, &extractedAnonymousFunctions, &identifierIndex),
              rearrangingParametersFrom: from,
              to: to,
              wrapperName: nil,
              returnType: returnType
            )
          }
        }
      } else {
        fatalError("Parameter rearrangement inference based on types has not been implemented yet.")
      }
    }
  }

  static func call(
    to reference: ActionUse,
    expectedPassedActionParameters: [ParameterIntermediate]?,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    isNativeArgument: Bool,
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceUnpacking: inout [String],
    extractedArgumentsForReferenceCounting: inout [String],
    isArgumentExtraction: Bool = false,
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    isThrough: Bool,
    isDetachment: Bool = false,
    isDirectReturn: Bool,
    cleanUpCode: inout String,
    inlineClosure: Bool,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    captures: inout [Capture]?
  ) -> String {
    if let literal = reference.literal {
      let resolvedReference = reference.resolvedResultType!!
      if !isArgumentExtraction,
        !extractedArgumentsForReferenceCounting.isEmpty,
        nativeRelease(
          of: resolvedReference,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        ) != nil {
        return extractedArgumentsForReferenceCounting.removeFirst()
      }
      let type = referenceLookup.lookupThing(resolvedReference.key)!
      return call(
        literal: literal,
        type: type,
        context: context,
        localLookup: localLookup,
        referenceLookup: referenceLookup,
        isNativeArgument: isNativeArgument,
        extractedCoverageRegistrations: &extractedCoverageRegistrations,
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
        extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
        isArgumentExtraction: isArgumentExtraction,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        isDirectReturn: isDirectReturn,
        cleanUpCode: &cleanUpCode,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        normalizeNextNestedLiteral: normalizeNextNestedLiteral,
        mode: mode,
        identifierIndex: &identifierIndex,
        captures: &captures
      )
    }
    if reference.isList {
      let resolvedReference = reference.resolvedResultType!!
      if !isArgumentExtraction,
        !extractedArgumentsForReferenceCounting.isEmpty,
        nativeRelease(
          of: resolvedReference,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        ) != nil {
        return extractedArgumentsForReferenceCounting.removeFirst()
      }
      return callListLiteral(
        literal: reference,
        context: context,
        localLookup: localLookup,
        referenceLookup: referenceLookup,
        extractedCoverageRegistrations: &extractedCoverageRegistrations,
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
        extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        cleanUpCode: &cleanUpCode,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        normalizeNextNestedLiteral: normalizeNextNestedLiteral,
        mode: mode,
        identifierIndex: &identifierIndex,
        captures: &captures
      )
    }
    if let actionLiteral = reference.actionLiteral {
      guard case .action(let assembledActionParameters, let assembledActionReturn) = reference.resolvedResultType!! else { fatalError() }
      return rearrangeParametersIfNecessary(
        actionTypeParameters: assembledActionParameters,
        actionTypeReturn: assembledActionReturn,
        rearrangementList: reference.rearrangedParameters,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex,
        lookupActionOutputName: { nil },
        lookupCallOrder: { _ in reference.rearrangedParameters },
        lookupCallParameterTypes: { _ in assembledActionParameters },
        expectedPassedActionParameters: expectedPassedActionParameters!,
        anonymousCounter: &anonymousCounter,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        directPass: { anonymousCounter, extractedAnonymousFunctions, identifierIndex in
          return pass(
            actionLiteral: actionLiteral,
            reference: reference,
            localLookup: localLookup,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex,
            context: context,
            earlyReturnOpportunity: &earlyReturnOpportunity,
            coverageIndex: coverageIndex,
            clashAvoidanceCounter: &clashAvoidanceCounter,
            anonymousCounter: &anonymousCounter,
            extractedAnonymousFunctions: &extractedAnonymousFunctions,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            inlined: inlineClosure,
            inliningLevel: inliningLevel,
            inliningArguments: inliningArguments,
            mode: mode
          )
        },
        wrappedNode: { anonymousCounter, extractedAnonymousFunctions, identifierIndex in
          return pass(
            actionLiteral: actionLiteral,
            reference: reference,
            localLookup: localLookup,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex,
            context: context,
            earlyReturnOpportunity: &earlyReturnOpportunity,
            coverageIndex: coverageIndex,
            clashAvoidanceCounter: &clashAvoidanceCounter,
            anonymousCounter: &anonymousCounter,
            extractedAnonymousFunctions: &extractedAnonymousFunctions,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            inlined: inlineClosure,
            inliningLevel: inliningLevel,
            inliningArguments: inliningArguments,
            mode: mode
          )
        }
      )
    }
    let signature = reference.arguments.map({ $0.resolvedResultType!! })
    if let inlined = inliningArguments[reference.actionName] {
      if let executionType = inlined.executionType,
         reference.resolvedResultType??.key.resolving(fromReferenceLookup: referenceLookup) == executionType {
        return inlined.executionArgument!
      } else {
        return dereference(
          throughParameter: inlined.argument,
          forwarding: !(inlined.stillNeedsDereferencingIfNativeArgument && isNativeArgument)
        )
      }
    } else if reference.passage == .out {
      var result = sanitize(identifier: reference.actionName, leading: true, entire: true)
      if inliningLevel != 0 {
        result.append("\(inliningLevel)")
      }
      return result
    } else if let local = localLookup.lookupAction(
      reference.actionName,
      signature: signature,
      specifiedReturnValue: reference.resolvedResultType,
      externalLookup: referenceLookup
    ) {
      var name = String(sanitize(identifier: local.names.identifier(), leading: true, entire: true))
      if inliningLevel != 0 {
        name.append("\(inliningLevel)")
      }
      if captures != nil {
        captures?.append(
          Capture(
            name: name,
            type: source(
              for: reference.resolvedResultType!!,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            ),
            isThroughParameter: false
          )
        )
      }
      return name
    } else if let parameter = context?.lookupParameter(reference.actionName) {
      let parameterName = nativeName(of: parameter) ?? sanitize(identifier: parameter.names.identifier(), leading: true, entire: true)
      if captures != nil {
        captures?.append(
          Capture(
            name: parameterName,
            type: source(
              for: reference.resolvedResultType!!,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            ),
            isThroughParameter: parameter.passage == .through
          )
        )
      }
      if parameter.passAction.returnValue?.key.resolving(fromReferenceLookup: referenceLookup)
        == reference.resolvedResultType!?.key.resolving(fromReferenceLookup: referenceLookup) {
        var returnValue: String
        if parameter.passage == .through {
          returnValue = dereference(
            throughParameter: parameterName,
            forwarding: reference.passage == .through && !isNativeArgument
          )
        } else {
          returnValue = parameterName
        }
        if isDirectReturn,
          let hold = nativeHold(
            on: parameter.type,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )  {
          return apply(
            nativeReferenceCountingAction: hold,
            around: returnValue,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
        } else {
          return returnValue
        }
      } else {
        return call(
          to: parameter.executeAction!,
          reference: reference,
          expectedPassedActionParameters: expectedPassedActionParameters,
          context: context,
          localLookup: localLookup,
          referenceLookup: referenceLookup,
          parameterName: parameterName,
          extractedCoverageRegistrations: &extractedCoverageRegistrations,
          earlyReturnOpportunity: &earlyReturnOpportunity,
          coverageIndex: coverageIndex,
          clashAvoidanceCounter: &clashAvoidanceCounter,
          anonymousCounter: &anonymousCounter,
          extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
          extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
          extractedAnonymousFunctions: &extractedAnonymousFunctions,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          cleanUpCode: &cleanUpCode,
          inliningLevel: inliningLevel,
          inliningArguments: [:],
          normalizeNextNestedLiteral: normalizeNextNestedLiteral,
          mode: mode,
          identifierIndex: &identifierIndex,
          captures: &captures
        )
      }
    } else {
      let action = referenceLookup.lookupAction(
        reference.actionName,
        signature: signature,
        specifiedReturnValue: reference.resolvedResultType
      )!
      if !isDirectReturn,
         !isArgumentExtraction {
        if !extractedArgumentsForReferenceCounting.isEmpty,
           reference.passage != .through,
           let result = action.returnValue,
           nativeRelease(
            of: result,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
           ) != nil {
          return extractedArgumentsForReferenceCounting.removeFirst()
        }
        if !extractedArgumentsForReferenceUnpacking.isEmpty,
          reference.arguments.contains(where: { $0.passage == .through }) {
          return extractedArgumentsForReferenceUnpacking.removeFirst()
        }
      }
      let basicCall: String = call(
        to: action,
        reference: reference,
        expectedPassedActionParameters: expectedPassedActionParameters,
        context: context,
        localLookup: localLookup,
        referenceLookup: referenceLookup,
        parameterName: nil,
        extractedCoverageRegistrations: &extractedCoverageRegistrations,
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
        extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        cleanUpCode: &cleanUpCode,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        normalizeNextNestedLiteral: normalizeNextNestedLiteral,
        mode: mode,
        identifierIndex: &identifierIndex,
        captures: &captures
      )
      if mode.hasTestCoverage,
        action.deservesTesting,
         action.isFlow || action.isCreation || action.isMemberWrapper
           || nativeImplementation(of: action) != nil,
        let coverageIdentifier = action.coverageRegionIdentifier(),
        let index = coverageIndex[coverageIdentifier] {
        extractedCoverageRegistrations.append(coverageRegistration(index: index))
      }
      if !isThrough,
        !isDetachment,
        action.isAccessor,
        let returnType = action.returnValue,
        let hold = nativeHold(
          on: returnType,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        ) {
        return apply(
          nativeReferenceCountingAction: hold,
          around: basicCall,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      } else {
        return staticEvaluations[basicCall] ?? basicCall
      }
    }
  }
  static func call(
    to action: ActionIntermediate,
    reference: ActionUse,
    expectedPassedActionParameters: [ParameterIntermediate]?,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    parameterName: String?,
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceUnpacking: inout [String],
    extractedArgumentsForReferenceCounting: inout [String],
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    captures: inout [Capture]?
  ) -> String {
    var didUseClashAvoidance = false
    defer {
      if didUseClashAvoidance {
        clashAvoidanceCounter += 1
      }
    }
    if let native = nativeImplementation(of: action) {
      let usedParameters = action.parameters.ordered(for: reference.actionName)
      var accumulator = ""
      var nativeWrap: NativeActionExpressionIntermediate?
      var beforeCleanUp: String? = nil
      var local = ReferenceDictionary(scope: .local)
      let nativeExpression = native.expression
      for index in nativeExpression.textComponents.indices {
        accumulator.append(contentsOf: String(nativeExpression.textComponents[index]))
        if index != nativeExpression.textComponents.indices.last {
          let parameter = nativeExpression.parameters[index]
          if let type = parameter.typeInstead {
            if parameter.hold {
              nativeWrap = nativeHold(
                on: type,
                referenceLookup: referenceLookup,
                identifierIndex: &identifierIndex
              )
            } else {
              let typeSource = source(
                for: type,
                referenceLookup: referenceLookup,
                identifierIndex: &identifierIndex
              )
              if parameter.sanitizedForIdentifier {
                accumulator.append(contentsOf: identifierPrefix(for: typeSource))
              } else {
                accumulator.append(contentsOf: typeSource)
              }
            }
          } else if let enumerationCase = parameter.caseInstead {
            switch enumerationCase {
            case .simple, .compound, .action, .statements, .partReference:
              fatalError("Only enumeration cases should be stored in “caseInstead”.")
            case .enumerationCase(enumeration: let type, identifier: let identifier):
              let reference = caseReference(
                name: sanitize(identifier: identifier, leading: true, entire: true),
                type: source(
                  for: type,
                  referenceLookup: referenceLookup,
                  identifierIndex: &identifierIndex
                ),
                simple: false,
                ignoringValue: true
              )
              accumulator.append(contentsOf: reference)
            }
          } else {
            let name = parameter.name
            if parameter.unique {
              accumulator.append(sanitize(identifier: name, leading: true, entire: true))
              accumulator.append(String(clashAvoidanceCounter))
              didUseClashAvoidance = true
            } else if parameter.remainderOfScope {
              beforeCleanUp = accumulator
              accumulator = ""
            } else if let argumentIndex = usedParameters.firstIndex(where: { $0.names.contains(name) }) {
              let argument = reference.arguments[argumentIndex]
              switch argument {
              case .action(let actionArgument):
                var result: String
                if parameter.text {
                  result = String(UnicodeText(actionArgument.literal!.string))
                } else {
                  result = call(
                    to: actionArgument,
                    expectedPassedActionParameters: resolveExpectedParameterOrder(for: usedParameters[argumentIndex].executeAction),
                    context: context,
                    localLookup: localLookup + [local],
                    referenceLookup: referenceLookup,
                    isNativeArgument: true,
                    extractedCoverageRegistrations: &extractedCoverageRegistrations,
                    earlyReturnOpportunity: &earlyReturnOpportunity,
                    coverageIndex: coverageIndex,
                    clashAvoidanceCounter: &clashAvoidanceCounter,
                    anonymousCounter: &anonymousCounter,
                    extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
                    extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
                    extractedAnonymousFunctions: &extractedAnonymousFunctions,
                    alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
                    isThrough: actionArgument.passage == .through,
                    isDirectReturn: false,
                    cleanUpCode: &cleanUpCode,
                    inlineClosure: parameter.inlined,
                    inliningLevel: inliningLevel,
                    inliningArguments: inliningArguments,
                    normalizeNextNestedLiteral: normalizeNextNestedLiteral,
                    mode: mode,
                    identifierIndex: &identifierIndex,
                    captures: &captures
                  )
                  modify(
                    nativeParameter: &result,
                    accordingTo: parameter,
                    condition: { $0.hold },
                    argument: actionArgument,
                    referenceLookup: referenceLookup,
                    identifierIndex: &identifierIndex,
                    getImplementation: nativeHold,
                    cleanUpCode: &cleanUpCode
                  )
                  modify(
                    nativeParameter: &result,
                    accordingTo: parameter,
                    condition: { $0.release },
                    skipEntirelyIfIrrelevant: true,
                    argument: actionArgument,
                    referenceLookup: referenceLookup,
                    identifierIndex: &identifierIndex,
                    getImplementation: nativeRelease,
                    cleanUpCode: &cleanUpCode
                  )
                  modify(
                    nativeParameter: &result,
                    accordingTo: parameter,
                    condition: { $0.copy },
                    argument: actionArgument,
                    referenceLookup: referenceLookup,
                    identifierIndex: &identifierIndex,
                    getImplementation: nativeCopy,
                    cleanUpCode: &cleanUpCode
                  )
                  modify(
                    nativeParameter: &result,
                    accordingTo: parameter,
                    condition: { $0.held },
                    argument: actionArgument,
                    referenceLookup: referenceLookup,
                    identifierIndex: &identifierIndex,
                    getImplementation: nativeRelease,
                    delayUntilCleanUp: true,
                    cleanUpCode: &cleanUpCode
                  )
                  if parameter.parenthesizeBraces,
                    result.contains(where: { $0 == "{" || $0 == "}" }) {
                    result = "(\(result))"
                  }
                  if parameter.parenthesizeComplex
                    || // can escape hierarchy
                    (nativeExpression.textComponents[index].isEmpty
                      || (nativeExpression.textComponents[index...].dropFirst().first?.isEmpty ?? true))
                  {
                    result = parenthesizeIfComplex(argument: result)
                  }
                }
                accumulator.append(
                  contentsOf: result
                )
              case .flow(let statements):
                if mode.hasTestCoverage,
                   let coverage = flowCoverageRegistration(
                    identifier: { statements.openingBrace?.location.stableEndLocation() },
                    earlyReturnOpportunity: &earlyReturnOpportunity,
                    coverageIndex: coverageIndex,
                    indentationLevel: 1,
                    statements: statements.statements[...]
                   ) {
                  accumulator.append(coverage)
                }
                accumulator.append("\n")
                accumulator.append(
                  contentsOf: source(
                    for: statements.statements,
                    context: context,
                    localLookup: localLookup + [local],
                    earlyReturnOpportunity: &earlyReturnOpportunity,
                    coverageIndex: coverageIndex,
                    clashAvoidanceCounter: &clashAvoidanceCounter,
                    anonymousCounter: &anonymousCounter,
                    extractedAnonymousFunctions: &extractedAnonymousFunctions,
                    alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
                    referenceLookup: referenceLookup,
                    inliningLevel: inliningLevel,
                    inliningArguments: inliningArguments,
                    mode: mode,
                    identifierIndex: &identifierIndex,
                    indentationLevel: 1,
                    captures: &captures
                  ).joined(separator: "\n")
                )
                accumulator.append("\n")
              }
              let newActions = argument.localActions()
              for new in newActions {
                _ = local.add(action: new)
              }
              if !newActions.isEmpty {
                local.resolveTypeIdentifiers(externalLookup: referenceLookup + localLookup)
              }
            } else {
              fatalError()
            }
          }
        }
      }
      if let wrap = nativeWrap {
        accumulator = apply(
          nativeReferenceCountingAction: wrap,
          around: accumulator,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      }
      if let before = beforeCleanUp {
        cleanUpCode.prepend(contentsOf: accumulator)
        return before
      } else {
        return accumulator
      }
    } else if action.isMemberWrapper {
      let name = parameterName ?? sanitize(identifier: action.names.identifier(), leading: true, entire: true)
      if case .partReference = action.returnValue! {
        return name
      } else {
        let type = source(
          for: action.returnValue!,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
        return caseReference(
          name: name,
          type: type,
          simple: isSimpleEnumeration(action.returnValue!, referenceLookup: referenceLookup),
          ignoringValue: (action.isFlow && action.isMemberWrapper) || action.isEnumerationValueWrapper
        )
      }
    } else if action.isFlow {
      let parameters = action.parameters.ordered(for: reference.actionName)
      var newInliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)] = [:]
      var locals = ReferenceDictionary(scope: .local)
      for index in parameters.indices {
        let parameter = parameters[index]
        let argument = reference.arguments[index]
        switch argument {
        case .action(let action):
          newInliningArguments[parameter.names.identifier()] = (
            argument: call(
              to: action,
              expectedPassedActionParameters: resolveExpectedParameterOrder(for: parameter.executeAction),
              context: context,
              localLookup: localLookup + [locals],
              referenceLookup: referenceLookup,
              isNativeArgument: false,
              extractedCoverageRegistrations: &extractedCoverageRegistrations,
              earlyReturnOpportunity: &earlyReturnOpportunity,
              coverageIndex: coverageIndex,
              clashAvoidanceCounter: &clashAvoidanceCounter,
              anonymousCounter: &anonymousCounter,
              extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
              extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
              extractedAnonymousFunctions: &extractedAnonymousFunctions,
              alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
              isThrough: action.passage == .through,
              isDirectReturn: false,
              cleanUpCode: &cleanUpCode,
              inlineClosure: false,
              inliningLevel: inliningLevel,
              inliningArguments: inliningArguments,
              normalizeNextNestedLiteral: normalizeNextNestedLiteral,
              mode: mode,
              identifierIndex: &identifierIndex,
              captures: &captures
            ),
            stillNeedsDereferencingIfNativeArgument: context?.lookupParameter(action.actionName) != nil
              && action.passage == .through,
            executionType: parameter.executeAction?.returnValue?.key.resolving(fromReferenceLookup: referenceLookup),
            executionArgument: parameter.executeAction == nil ? nil : call(
              to: action,
              expectedPassedActionParameters: resolveExpectedParameterOrder(for: parameter.executeAction),
              context: context,
              localLookup: localLookup + [locals],
              referenceLookup: referenceLookup,
              isNativeArgument: false,
              extractedCoverageRegistrations: &extractedCoverageRegistrations,
              earlyReturnOpportunity: &earlyReturnOpportunity,
              coverageIndex: coverageIndex,
              clashAvoidanceCounter: &clashAvoidanceCounter,
              anonymousCounter: &anonymousCounter,
              extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
              extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
              extractedAnonymousFunctions: &extractedAnonymousFunctions,
              alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
              isThrough: action.passage == .through,
              isDirectReturn: false,
              cleanUpCode: &cleanUpCode,
              inlineClosure: true,
              inliningLevel: inliningLevel,
              inliningArguments: inliningArguments,
              normalizeNextNestedLiteral: normalizeNextNestedLiteral,
              mode: mode,
              identifierIndex: &identifierIndex,
              captures: &captures
            )
          )
          let newActions = action.localActions()
          for local in newActions {
            _ = locals.add(action: local)
          }
          if !newActions.isEmpty {
            locals.resolveTypeIdentifiers(externalLookup: referenceLookup)
          }
        case .flow(let flow):
          var source: [String] = source(
            for: flow.statements,
            context: context,
            localLookup: localLookup + [locals],
            earlyReturnOpportunity: &earlyReturnOpportunity,
            coverageIndex: coverageIndex,
            clashAvoidanceCounter: &clashAvoidanceCounter,
            anonymousCounter: &anonymousCounter,
            extractedAnonymousFunctions: &extractedAnonymousFunctions,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            referenceLookup: referenceLookup,
            inliningLevel: inliningLevel,
            inliningArguments: inliningArguments,
            mode: mode,
            identifierIndex: &identifierIndex,
            indentationLevel: 0,
            captures: &captures
          )
          if mode.hasTestCoverage,
            let coverage = flowCoverageRegistration(
              identifier: { flow.openingBrace?.location.stableEndLocation() },
              earlyReturnOpportunity: &earlyReturnOpportunity,
              coverageIndex: coverageIndex,
              indentationLevel: 0,
              statements: flow.statements[...]
          ) {
            source = [coverage] + source
          }
          newInliningArguments[parameter.names.identifier()] = (
            argument: source.joined(separator: "\n"),
            stillNeedsDereferencingIfNativeArgument: false,
            executionType: nil,
            executionArgument: nil
          )
        }
      }
      var nestedEarlyReturnOpportunity = false
      return source(
        for: action.implementation!.statements,
        context: action,
        localLookup: localLookup,
        earlyReturnOpportunity: &nestedEarlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        referenceLookup: referenceLookup,
        inliningLevel: inliningLevel + 1,
        inliningArguments: newInliningArguments,
        mode: mode,
        identifierIndex: &identifierIndex,
        indentationLevel: 0,
        captures: &captures
      ).joined(separator: "\n")
    } else {
      if action.isReferenceWrapper {
        guard case .action(let returnedActionParameters, let returnedActionReturn) = action.returnValue! else { fatalError() }
        let referencedIdentifier = action.names.identifier()
        var referencedAction = referenceLookup.lookupAction(referencedIdentifier, signature: returnedActionParameters, specifiedReturnValue: returnedActionReturn)!
        if nativeImplementation(of: referencedAction) != nil {
          referencedAction = referencedAction.passableWrapper()
          var irrelevantRequirements: Set<String> = []
          let passableWrapper = self.declaration(
            for: referencedAction,
            externalReferenceLookup: referenceLookup,
            mode: mode,
            identifierIndex: &identifierIndex,
            isAbsorbedMember: false,
            hasBeenRelocated: false,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            alreadyHandledNativeRequirements: &irrelevantRequirements,
            coverageIndex: coverageIndex,
            anonymousCounter: &anonymousCounter
          )!.declaration.full
          if alreadyHandledPassableWrappers.insert(passableWrapper).inserted {
            extractedAnonymousFunctions.append(passableWrapper)
          }
        }
        let referencedName = nativeName(of: referencedAction, referenceLookup: referenceLookup)
          ?? parameterName
          ?? capLengthOf(
            identifier:  sanitize(
              identifier: referencedAction.globallyUniqueIdentifier(referenceLookup: referenceLookup),
              leading: true,
              entire: true
            ),
            index: &identifierIndex
          )
        return rearrangeParametersIfNecessary(
          actionTypeParameters: returnedActionParameters,
          actionTypeReturn: returnedActionReturn,
          rearrangementList: reference.rearrangedParameters,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex,
          lookupActionOutputName: {
            return nativeNameDeclaration(of: referencedAction) ?? referencedAction.names.identifier()
          },
          lookupCallOrder: { outputName in
            return order(
              reference.rearrangedParameters,
              for: referencedAction.parameters.reordering(from: reference.actionName, to: outputName!)
            )
          },
          lookupCallParameterTypes: { outputName in
            return referencedAction.parameters.ordered(for: outputName!).map({ $0.type })
          },
          expectedPassedActionParameters: expectedPassedActionParameters!,
          anonymousCounter: &anonymousCounter,
          extractedAnonymousFunctions: &extractedAnonymousFunctions,
          directPass: { _, _, _ in
            let prefix = actionReferencePrefix(isVariable: parameterName != nil) ?? ""
            return "\(prefix)\(referencedName)"
          },
          wrappedNode: { _, _, _ in referencedName }
        )
      } else {
        var argumentsArray: [String] = []
        let outputName = nativeNameDeclaration(of: action) ?? action.names.identifier()
        let parameters = action.parameters.ordered(for: outputName)
        let arguments = order(reference.arguments, for: action.parameters.reordering(from: reference.actionName, to: outputName))
        for argumentIndex in arguments.indices {
          let argument = arguments[argumentIndex]
          let parameter = parameters[argumentIndex]
          let parameterLabel = nativeLabel(of: parameter, isCreation: action.isCreation)
            .map({ $0 == "" ? "" : "\($0): " }) ?? ""
          switch argument {
          case .action(let actionArgument):
            if actionArgument.passage == .through {
              let nestedCall = call(
                to: actionArgument,
                expectedPassedActionParameters: resolveExpectedParameterOrder(for: parameter.executeAction),
                context: context,
                localLookup: localLookup,
                referenceLookup: referenceLookup,
                isNativeArgument: false,
                extractedCoverageRegistrations: &extractedCoverageRegistrations,
                earlyReturnOpportunity: &earlyReturnOpportunity,
                coverageIndex: coverageIndex,
                clashAvoidanceCounter: &clashAvoidanceCounter,
                anonymousCounter: &anonymousCounter,
                extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
                extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
                extractedAnonymousFunctions: &extractedAnonymousFunctions,
                alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
                isThrough: actionArgument.passage == .through,
                isDirectReturn: false,
                cleanUpCode: &cleanUpCode,
                inlineClosure: false,
                inliningLevel: inliningLevel,
                inliningArguments: inliningArguments,
                normalizeNextNestedLiteral: normalizeNextNestedLiteral,
                mode: mode,
                identifierIndex: &identifierIndex,
                captures: &captures
              )
              var reference = passReference(
                to: nestedCall,
                forwarding: context?.parameters.parameter(named: actionArgument.actionName)?.passage == .through,
                isAddressee: nativeIsMember(action: action) && argumentsArray.isEmpty
              )
              if !nestedCall.unicodeScalars.allSatisfy({ allowedIdentifierContinuationCharacters.contains($0) }),
                let referenceType = actionArgument.resolvedResultType?.flatMap({ $0 }),
                let detachmentAction = nativeDetachment(
                  from: referenceType,
                  referenceLookup: referenceLookup,
                  identifierIndex: &identifierIndex
                ) {
                reference = apply(
                  nativeReferenceCountingAction: detachmentAction,
                  around: reference,
                  referenceLookup: referenceLookup,
                  identifierIndex: &identifierIndex
                )
              }
              argumentsArray.append(
                parameterLabel + reference
              )
            } else {
              let basicCall = call(
                to: actionArgument,
                expectedPassedActionParameters: resolveExpectedParameterOrder(for: parameter.executeAction),
                context: context,
                localLookup: localLookup,
                referenceLookup: referenceLookup,
                isNativeArgument: false,
                extractedCoverageRegistrations: &extractedCoverageRegistrations,
                earlyReturnOpportunity: &earlyReturnOpportunity,
                coverageIndex: coverageIndex,
                clashAvoidanceCounter: &clashAvoidanceCounter,
                anonymousCounter: &anonymousCounter,
                extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
                extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
                extractedAnonymousFunctions: &extractedAnonymousFunctions,
                alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
                isThrough: actionArgument.passage == .through,
                isDirectReturn: false,
                cleanUpCode: &cleanUpCode,
                inlineClosure: false,
                inliningLevel: inliningLevel,
                inliningArguments: inliningArguments,
                normalizeNextNestedLiteral: normalizeNextNestedLiteral,
                mode: mode,
                identifierIndex: &identifierIndex,
                captures: &captures
              )
              let wrappedCall: String
              if action.isCreation,
                let partiallyUnwrapped = actionArgument.resolvedResultType,
                let memberType: ParsedTypeReference = partiallyUnwrapped,
                let hold = nativeHold(
                  on: memberType,
                  referenceLookup: referenceLookup,
                  identifierIndex: &identifierIndex
                ) {
                wrappedCall = apply(
                  nativeReferenceCountingAction: hold,
                  around: basicCall,
                  referenceLookup: referenceLookup,
                  identifierIndex: &identifierIndex
                )
              } else {
                wrappedCall = basicCall
              }
              argumentsArray.append(
                parameterLabel + wrappedCall
              )
            }
          case .flow:
            fatalError("Statement parameters are only supported in native implementations (so far).")
          }
        }
        if action.isCreation {
          let type = source(
            for: action.returnValue!,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
          if infersConstructors {
            argumentsArray = referenceLookup.lookupThing(action.returnValue!.key)!.parts.map { part in
              let index = parameters.firstIndex(where: { !$0.names.intersection(part.names).isEmpty })!
              return argumentsArray[index]
            }
          }
          let arguments = argumentsArray.joined(separator: ", ")
          return createInstance(of: type, parts: arguments)
        } else {
          let name = nativeName(of: action, referenceLookup: referenceLookup)
            ?? parameterName
            ?? capLengthOf(
              identifier:  sanitize(
                identifier: action.globallyUniqueIdentifier(referenceLookup: referenceLookup),
                leading: true,
                entire: true
              ),
              index: &identifierIndex
            )
          let nameStart = name.unicodeScalars.first(where: { $0 != "_" }).map({ String($0) }) ?? ""
          if sanitize(identifier: UnicodeText(nameStart), leading: false, entire: false) != nameStart {
            return "\(argumentsArray.joined(separator: " \(name) "))"
          } else {
            var result: String = ""
            var modifiedName = name
            if nativeIsInitializer(action: action) {
              modifiedName = source(
                for: action.returnValue!,
                referenceLookup: referenceLookup,
                identifierIndex: &identifierIndex
              )
            } else if nativeIsStaticMember(action: action) {
              if let inference = staticMemberInferredType {
                if modifiedName.unicodeScalars.starts(with: inference) {
                  modifiedName.unicodeScalars.removeFirst(inference.count)
                  modifiedName.prepend(
                    contentsOf: source(
                      for: action.returnValue!,
                      referenceLookup: referenceLookup,
                      identifierIndex: &identifierIndex
                    )
                  )
                }
              }
            } else if nativeIsMember(action: action) {
              let first = argumentsArray.removeFirst()
              result.append(contentsOf: parenthesizeIfComplex(argument: first))
              if name != "subscript" {
                result.append(contentsOf: ".")
              }
            }
            if nativeIsProperty(action: action) {
              result.append(contentsOf: modifiedName)
            } else {
              let arguments = argumentsArray.joined(separator: ", ")
              if name == "subscript" {
                result.append(contentsOf: "[\(arguments)]")
              } else {
                result.append(contentsOf: "\(modifiedName)(\(arguments))")
              }
            }
            return result
          }
        }
      }
    }
  }

  static func argumentsNeedingExtractionForImmediateReferenceUnpacking(
    from action: ActionUse,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceCounting: inout [String],
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    captures: inout [Capture]?
  ) -> ReferencePassingExtractions {
    var entries = ReferencePassingExtractions()

    if action.arguments.allSatisfy({ argument in
      if case .flow = argument {
        return false
      } else {
        return true
      }
    }) {
      return entries
    }

    extractArgumentsForImmediateReferenceUnpacking(
      from: action,
      context: context,
      localLookup: localLookup,
      referenceLookup: referenceLookup,
      extractedCoverageRegistrations: &extractedCoverageRegistrations,
      earlyReturnOpportunity: &earlyReturnOpportunity,
      coverageIndex: coverageIndex,
      clashAvoidanceCounter: &clashAvoidanceCounter,
      anonymousCounter: &anonymousCounter,
      extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
      extractedAnonymousFunctions: &extractedAnonymousFunctions,
      alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
      cleanUpCode: &cleanUpCode,
      inliningLevel: inliningLevel,
      inliningArguments: inliningArguments,
      normalizeNextNestedLiteral: normalizeNextNestedLiteral,
      mode: mode,
      identifierIndex: &identifierIndex,
      entries: &entries,
      captures: &captures
    )
    return entries
  }
  static func extractArgumentsForImmediateReferenceUnpacking(
    from action: ActionUse,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceCounting: inout [String],
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    entries: inout ReferencePassingExtractions,
    captures: inout [Capture]?
  ) {
    for argument in action.arguments {
      var entriesInThisBranch = ReferencePassingExtractions()
      defer {
        entries.append(contentsOf: entriesInThisBranch)
      }
      switch argument {
      case .action(let action):
        extractArgumentsForImmediateReferenceUnpacking(
          from: action,
          context: context,
          localLookup: localLookup,
          referenceLookup: referenceLookup,
          extractedCoverageRegistrations: &extractedCoverageRegistrations,
          earlyReturnOpportunity: &earlyReturnOpportunity,
          coverageIndex: coverageIndex,
          clashAvoidanceCounter: &clashAvoidanceCounter,
          anonymousCounter: &anonymousCounter,
          extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
          extractedAnonymousFunctions: &extractedAnonymousFunctions,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          cleanUpCode: &cleanUpCode,
          inliningLevel: inliningLevel,
          inliningArguments: inliningArguments,
          normalizeNextNestedLiteral: normalizeNextNestedLiteral,
          mode: mode,
          identifierIndex: &identifierIndex,
          entries: &entriesInThisBranch,
          captures: &captures
        )

        if action.arguments.contains(where: { $0.passage == .through }),
          let result = argument.resolvedResultType,
          let actualResult = result {
          clashAvoidanceCounter += 1
          let localName = "local\(clashAvoidanceCounter)"
          let typeName = source(
            for: actualResult,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
          let call = self.call(
            to: action,
            expectedPassedActionParameters: nil,
            context: context,
            localLookup: localLookup,
            referenceLookup: referenceLookup,
            isNativeArgument: false,
            extractedCoverageRegistrations: &extractedCoverageRegistrations,
            earlyReturnOpportunity: &earlyReturnOpportunity,
            coverageIndex: coverageIndex,
            clashAvoidanceCounter: &clashAvoidanceCounter,
            anonymousCounter: &anonymousCounter,
            extractedArgumentsForReferenceUnpacking: &entriesInThisBranch.unused,
            extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
            isArgumentExtraction: true,
            extractedAnonymousFunctions: &extractedAnonymousFunctions,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            isThrough: action.passage == .through,
            isDirectReturn: false,
            cleanUpCode: &cleanUpCode,
            inlineClosure: false,
            inliningLevel: inliningLevel,
            inliningArguments: inliningArguments,
            normalizeNextNestedLiteral: normalizeNextNestedLiteral,
            mode: mode,
            identifierIndex: &identifierIndex,
            captures: &captures
          )
          entriesInThisBranch.append(
            ReferencePassingExtraction(
              localStorageDeclaration: localStorage(named: localName, ofType: typeName, containing: call),
              localName: localName
            )
          )
        }
      case .flow:
        break
      }
    }
  }

  static func argumentsExtractedForReferenceCounting(
    from action: ActionUse,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceUnpacking: inout [String],
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    captures: inout [Capture]?
  ) -> ReferenceCountedReturns {
    var entries = ReferenceCountedReturns()
    extractArgumentsForReferenceCounting(
      from: action,
      context: context,
      localLookup: localLookup,
      referenceLookup: referenceLookup,
      extractedCoverageRegistrations: &extractedCoverageRegistrations,
      earlyReturnOpportunity: &earlyReturnOpportunity,
      coverageIndex: coverageIndex,
      clashAvoidanceCounter: &clashAvoidanceCounter,
      anonymousCounter: &anonymousCounter,
      extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
      extractedAnonymousFunctions: &extractedAnonymousFunctions,
      alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
      cleanUpCode: &cleanUpCode,
      inliningLevel: inliningLevel,
      inliningArguments: inliningArguments,
      normalizeNextNestedLiteral: normalizeNextNestedLiteral,
      mode: mode,
      identifierIndex: &identifierIndex,
      entries: &entries,
      captures: &captures
    )
    return entries
  }
  static func extractArgumentsForReferenceCounting(
    from action: ActionUse,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    extractedCoverageRegistrations: inout [String],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedArgumentsForReferenceUnpacking: inout [String],
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    normalizeNextNestedLiteral: Bool,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    entries: inout ReferenceCountedReturns,
    captures: inout [Capture]?
  ) {
    var arguments = action.arguments
    if let referee = referenceLookup.lookupAction(
      action.actionName,
      signature: action.arguments.map({ $0.resolvedResultType!! }),
      specifiedReturnValue: action.resolvedResultType) {
      arguments = order(
        arguments,
        for: referee.parameters.reordering(
          from: action.actionName,
          to: nativeNameDeclaration(of: referee) ?? referee.names.identifier())
      )
    }
    for argument in arguments {
      var entriesInThisBranch = ReferenceCountedReturns()
      defer {
        entries.append(contentsOf: entriesInThisBranch)
      }
      switch argument {
      case .action(let action):
        if action.passage == .out || action.passage == .through {
          continue
        } else if localLookup.lookupAction(
          action.actionName,
          signature: action.arguments.map({ $0.resolvedResultType!! }),
          specifiedReturnValue: action.resolvedResultType,
          externalLookup: referenceLookup
        ) != nil {
          continue
        } else if context?.lookupParameter(action.actionName) != nil {
          continue
        } else {
          extractArgumentsForReferenceCounting(
            from: action,
            context: context,
            localLookup: localLookup,
            referenceLookup: referenceLookup,
            extractedCoverageRegistrations: &extractedCoverageRegistrations,
            earlyReturnOpportunity: &earlyReturnOpportunity,
            coverageIndex: coverageIndex,
            clashAvoidanceCounter: &clashAvoidanceCounter,
            anonymousCounter: &anonymousCounter,
            extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
            extractedAnonymousFunctions: &extractedAnonymousFunctions,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            cleanUpCode: &cleanUpCode,
            inliningLevel: inliningLevel,
            inliningArguments: inliningArguments,
            normalizeNextNestedLiteral: normalizeNextNestedLiteral,
            mode: mode,
            identifierIndex: &identifierIndex,
            entries: &entriesInThisBranch,
            captures: &captures
          )
        }

        if let result = argument.resolvedResultType,
          let actualResult = result,
          let release = nativeRelease(
            of: actualResult,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          ) {
          clashAvoidanceCounter += 1
          let localName = "local\(clashAvoidanceCounter)"
          let typeName = source(
            for: actualResult,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
          let call = self.call(
            to: action,
            expectedPassedActionParameters: nil,
            context: context,
            localLookup: localLookup,
            referenceLookup: referenceLookup,
            isNativeArgument: false,
            extractedCoverageRegistrations: &extractedCoverageRegistrations,
            earlyReturnOpportunity: &earlyReturnOpportunity,
            coverageIndex: coverageIndex,
            clashAvoidanceCounter: &clashAvoidanceCounter,
            anonymousCounter: &anonymousCounter,
            extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
            extractedArgumentsForReferenceCounting: &entriesInThisBranch.unused,
            isArgumentExtraction: true,
            extractedAnonymousFunctions: &extractedAnonymousFunctions,
            alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
            isThrough: action.passage == .through,
            isDirectReturn: false,
            cleanUpCode: &cleanUpCode,
            inlineClosure: false,
            inliningLevel: inliningLevel,
            inliningArguments: inliningArguments,
            normalizeNextNestedLiteral: normalizeNextNestedLiteral,
            mode: mode,
            identifierIndex: &identifierIndex,
            captures: &captures
          )
          let releaseExpression = apply(
            nativeReferenceCountingAction: release,
            around: localName,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
          entriesInThisBranch.append(
            ReferenceCountedReturn(
              localStorageDeclaration: "\(typeName) \(localName) = \(call);",
              localName: localName,
              releaseStatement: "\(releaseExpression);"
            )
          )
        }
      case .flow:
        break
      }
    }
  }

  static func source(
    for statement: StatementIntermediate,
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    referenceLookup: [ReferenceDictionary],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    followingStatements: Array<StatementIntermediate>.SubSequence,
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    cleanUpCode: inout String,
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    existingReferences: inout Set<String>,
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    indentationLevel: Int,
    captures: inout [Capture]?
  ) -> [String] {
    var entry = ""
    if let action = statement.action {
      var referenceList: [(reference: String, type: String)] = []
      var extractedCoverageRegistrations: [String] = []
      var extractedForReferenceUnpacking = ReferencePassingExtractions()
      if needsReferencePreparation {
        var extractedArgumentsForReferenceCounting: [String] = []
        extractedForReferenceUnpacking = argumentsNeedingExtractionForImmediateReferenceUnpacking(
          from: action,
          context: context,
          localLookup: localLookup,
          referenceLookup: referenceLookup,
          extractedCoverageRegistrations: &extractedCoverageRegistrations,
          earlyReturnOpportunity: &earlyReturnOpportunity,
          coverageIndex: coverageIndex,
          clashAvoidanceCounter: &clashAvoidanceCounter,
          anonymousCounter: &anonymousCounter,
          extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
          extractedAnonymousFunctions: &extractedAnonymousFunctions,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          cleanUpCode: &cleanUpCode,
          inliningLevel: inliningLevel,
          inliningArguments: inliningArguments,
          normalizeNextNestedLiteral: false,
          mode: mode,
          identifierIndex: &identifierIndex,
          captures: &captures
        )
        referenceList = statement.passedReferences(platform: self, referenceLookup: referenceLookup)
          .filter({ reference in
            return context?.parameters.parameter(named: reference.actionName)?.passage != .through
          })
          .map({ reference in
            var extractedArgumentsForReferenceUnpacking: [String] = []
            var extractedArgumentsForReferenceCounting: [String] = []
            return (
              reference: self.call(
                to: reference,
                expectedPassedActionParameters: nil,
                context: context,
                localLookup: localLookup,
                referenceLookup: referenceLookup,
                isNativeArgument: false,
                extractedCoverageRegistrations: &extractedCoverageRegistrations,
                earlyReturnOpportunity: &earlyReturnOpportunity,
                coverageIndex: coverageIndex,
                clashAvoidanceCounter: &clashAvoidanceCounter,
                anonymousCounter: &anonymousCounter,
                extractedArgumentsForReferenceUnpacking: &extractedArgumentsForReferenceUnpacking,
                extractedArgumentsForReferenceCounting: &extractedArgumentsForReferenceCounting,
                extractedAnonymousFunctions: &extractedAnonymousFunctions,
                alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
                isThrough: false,
                isDetachment: true,
                isDirectReturn: false,
                cleanUpCode: &cleanUpCode,
                inlineClosure: false,
                inliningLevel: inliningLevel,
                inliningArguments: inliningArguments,
                normalizeNextNestedLiteral: false,
                mode: mode,
                identifierIndex: &identifierIndex,
                captures: &captures
              ),
              type: source(
                for: reference.resolvedResultType!!,
                referenceLookup: referenceLookup,
                identifierIndex: &identifierIndex
              )
            )
          })
        for reference in referenceList {
          if let preparation = prepareReference(
            to: reference.reference,
            type: reference.type,
            update: existingReferences.contains(reference.reference)
          ) {
            entry.append(preparation.appending("\n"))
          }
        }
        if !extractedForReferenceUnpacking.all.isEmpty {
          for argument in extractedForReferenceUnpacking.all {
            entry.append(argument.localStorageDeclaration.appending("\n"))
          }
          for reference in referenceList.reversed() {
            if let unpack = unpackReference(to: reference.reference) {
              entry.append(unpack.appending("\n"))
            }
          }
          referenceList = []
        }
      }
      var remainingExtractedArgumentsForReferenceUnpacking = extractedForReferenceUnpacking.unused
      let extractedForReferenceCounting = argumentsExtractedForReferenceCounting(
        from: action,
        context: context,
        localLookup: localLookup,
        referenceLookup: referenceLookup,
        extractedCoverageRegistrations: &extractedCoverageRegistrations,
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedArgumentsForReferenceUnpacking: &remainingExtractedArgumentsForReferenceUnpacking,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        cleanUpCode: &cleanUpCode,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        normalizeNextNestedLiteral: false,
        mode: mode,
        identifierIndex: &identifierIndex,
        captures: &captures
      )
      if !extractedForReferenceCounting.all.isEmpty {
        for argument in extractedForReferenceCounting.all {
          entry.append(argument.localStorageDeclaration.appending("\n"))
          cleanUpCode.prepend(contentsOf: argument.releaseStatement.appending("\n"))
        }
      }
      var closingParenthesis = ""
      if statement.isReturn {
        if referenceList.isEmpty, cleanUpCode.isEmpty {
          entry.append(contentsOf: "return ")
        } else {
          let storageType = action.resolvedResultType!
          entry.append(
            contentsOf: returnDelayStorage(
              type: storageType
                .map({ thing in
                  return source(
                    for: thing,
                    referenceLookup: referenceLookup,
                    identifierIndex: &identifierIndex
                  )
                })
            )
          )
          if let expectedType = storageType,
            let hold = nativeHold(
              on: expectedType,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            ) {
            let call = apply(
              nativeReferenceCountingAction: hold,
              around: "",
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            )
            entry.append(contentsOf: call.dropLast())
            closingParenthesis = String(call.last!)
          }
        }
      }
      var nestedEarlyReturnOpportunity = false
      var remainingExtractedArgumentsForReferenceCounting = extractedForReferenceCounting.unused
      let mainStatementSource = self.statement(
        expression: call(
          to: action,
          expectedPassedActionParameters: nil,
          context: context,
          localLookup: localLookup,
          referenceLookup: referenceLookup,
          isNativeArgument: false,
          extractedCoverageRegistrations: &extractedCoverageRegistrations,
          earlyReturnOpportunity: &nestedEarlyReturnOpportunity,
          coverageIndex: coverageIndex,
          clashAvoidanceCounter: &clashAvoidanceCounter,
          anonymousCounter: &anonymousCounter,
          extractedArgumentsForReferenceUnpacking: &remainingExtractedArgumentsForReferenceUnpacking,
          extractedArgumentsForReferenceCounting: &remainingExtractedArgumentsForReferenceCounting,
          extractedAnonymousFunctions: &extractedAnonymousFunctions,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          isThrough: false,
          isDirectReturn: statement.isReturn,
          cleanUpCode: &cleanUpCode,
          inlineClosure: false,
          inliningLevel: inliningLevel,
          inliningArguments: inliningArguments,
          normalizeNextNestedLiteral: false,
          mode: mode,
          identifierIndex: &identifierIndex,
          captures: &captures
        ) + closingParenthesis
      )
      if staticEvaluationEliminationPrefixes.allSatisfy({ !mainStatementSource.starts(with: $0) }) {
        entry.append(contentsOf: mainStatementSource)
      }
      if !extractedCoverageRegistrations.isEmpty {
        entry = extractedCoverageRegistrations.joined(separator: "\n").appending("\n") + entry
      }
      if mode.hasTestCoverage,
        nestedEarlyReturnOpportunity,
        let coverage = flowCoverageRegistration(
          identifier: {
            return followingStatements.first?.action?.source?.location.stableStartLocation()
              ?? statement.action?.source?.location.stableEndLocation()
          },
          earlyReturnOpportunity: &earlyReturnOpportunity,
          coverageIndex: coverageIndex,
          indentationLevel: 0,
          statements: followingStatements
         ) {
        entry.append(coverage)
      }
      for reference in referenceList.reversed() {
        if let unpack = unpackReference(to: reference.reference) {
          entry.append("\n" + unpack)
        }
      }
      if !referenceList.isEmpty || !cleanUpCode.isEmpty {
        if statement.isReturn {
          entry.append(contentsOf: "\n" + cleanUpCode)
          entry.append(contentsOf: delayedReturn)
        }
        for reference in referenceList {
          existingReferences.insert(reference.reference)
        }
      }
    } else if statement.isReturn {
      if !cleanUpCode.isEmpty {
        entry.append(contentsOf: "\n" + cleanUpCode)
      }
      entry.append(contentsOf: self.statement(expression: "return"))
    } else {
      entry.append(contentsOf: deadEnd())
    }
    let presentIndent = String(repeating: indent, count: indentationLevel)
    entry = entry.replacingOccurrences(of: "\n", with: "\n\(presentIndent)")
    return (presentIndent + entry).components(separatedBy: "\n")
  }

  static func name(of parameter: ParameterIntermediate) -> String {
    return nativeName(of: parameter)
      ?? sanitize(identifier: parameter.names.identifier(), leading: true, entire: true)
  }
  static func source(
    for parameter: ParameterIntermediate,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    let name = self.name(of: parameter)
    if !isTyped {
      return name
    } else {
      switch parameter.type {
      case .simple, .compound:
        let label = nativeLabel(of: parameter, isCreation: false)
        let typeSource = source(
          for: parameter.type,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
        return parameterDeclaration(label: label, name: name, type: typeSource, isThrough: parameter.passage == .through)
      case .action(parameters: let actionParameters, returnValue: let actionReturn):
        let label = nativeLabel(of: parameter, isCreation: false)
        let parameters = actionParameters
          .map({ thing in
            return source(
              for: thing,
              referenceLookup: referenceLookup,
              identifierIndex: &identifierIndex
            )
          })
          .joined(separator: ", ")
        let returnValue: String
        if let specified = actionReturn {
          returnValue = source(
            for: specified,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
        } else {
          returnValue = emptyReturnTypeForActionType
        }
        return parameterDeclaration(
          label: label,
          name: name,
          parameters: parameters,
          returnValue: returnValue
        )
      case .statements:
        fatalError("Statements should have been handled elsewhere.")
      case .partReference:
        fatalError("Part references should have been handled elsewhere.")
      case .enumerationCase:
        fatalError("Enumeration cases should have been handled elsewhere.")
      }
    }
  }

  static func forwardDeclaration(
    for action: ActionIntermediate,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> OutputDeclaration<String>? {
    if nativeImplementation(of: action) != nil
      || action.isMemberWrapper {
      return nil
    }
    guard action.implementation != nil else {
      // creation
      return nil
    }

    let name = nativeName(of: action, referenceLookup: referenceLookup)
      ?? sanitize(
        identifier: action.globallyUniqueIdentifier(referenceLookup: referenceLookup),
        leading: true,
        entire: true
      )
    var fileName: String?
    let parameters = action.parameters.ordered(
      for: nativeNameDeclaration(of: action) ?? action.names.identifier()
    )
      .map({ thing in
        if fileName == nil {
          fileName = source(
            for: thing.type,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          )
        }
        return source(
          for: thing,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      })
      .joined(separator: ", ")

    let returnValue: String?
    if let specified = action.returnValue {
      if fileName == nil {
        fileName = source(
          for: specified,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
      }
      returnValue = source(
        for: specified,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
    } else {
      returnValue = emptyReturnType
    }

    let returnSection = returnValue.flatMap({ self.returnSection(with: $0, isProperty: false) })

    return forwardActionDeclaration(
      name: name,
      parameters: parameters,
      returnSection: returnSection
    ).map { declaration in
      OutputDeclaration(
        declaration: declaration,
        idiomaticLocation: fileName ?? emptyReturnTypeForActionType
      )
    }
  }

  static func source(
    for statements: [StatementIntermediate],
    context: ActionIntermediate?,
    localLookup: [ReferenceDictionary],
    earlyReturnOpportunity: inout Bool,
    coverageIndex: [UnicodeText: Int],
    clashAvoidanceCounter: inout Int,
    anonymousCounter: inout Int,
    extractedAnonymousFunctions: inout [String],
    alreadyHandledPassableWrappers: inout Set<String>,
    referenceLookup: [ReferenceDictionary],
    inliningLevel: Int,
    inliningArguments: [UnicodeText: (argument: String, stillNeedsDereferencingIfNativeArgument: Bool, executionType: TypeReference?, executionArgument: String?)],
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    indentationLevel: Int,
    captures: inout [Capture]?
  ) -> [String] {
    var locals = ReferenceDictionary(scope: .local)
    var cleanUpCode = ""
    var existingReferences: Set<String> = []
    var inOrder = statements.indices.flatMap({ entryIndex in
      let entry = statements[entryIndex]
      let result = source(
        for: entry,
        context: context,
        localLookup: localLookup + [locals],
        referenceLookup: referenceLookup + [locals],
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        followingStatements: statements[entryIndex...].dropFirst(),
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        cleanUpCode: &cleanUpCode,
        inliningLevel: inliningLevel,
        inliningArguments: inliningArguments,
        existingReferences: &existingReferences,
        mode: mode,
        identifierIndex: &identifierIndex,
        indentationLevel: indentationLevel,
        captures: &captures
      )
      let newActions = entry.localActions()
      for local in newActions {
        _ = locals.add(action: local)
      }
      if !newActions.isEmpty {
        locals.resolveTypeIdentifiers(externalLookup: referenceLookup)
      }
      return result
    })
    if !(statements.last?.isReturn ?? false) {
      if inOrder.isEmpty {
        inOrder.append(cleanUpCode)
      } else {
        if !cleanUpCode.isEmpty {
          inOrder[inOrder.indices.last!].append(contentsOf: "\n" + cleanUpCode)
        }
      }
    }
    return inOrder.filter({ !$0.allSatisfy({ $0 == " " }) })
  }

  static func declaration(
    for action: ActionIntermediate,
    externalReferenceLookup: [ReferenceDictionary],
    mode: CompilationMode,
    identifierIndex: inout [String: [String: Int]],
    isAbsorbedMember: Bool,
    hasBeenRelocated: Bool,
    alreadyHandledPassableWrappers: inout Set<String>,
    alreadyHandledNativeRequirements: inout Set<String>,
    coverageIndex: [UnicodeText: Int],
    anonymousCounter: inout Int
  ) -> OutputDeclaration<UniqueDeclaration>? {
    if action.isMemberWrapper {
      return nil
    }

    var fileName: String?
    var parameterEntries = action.parameters.ordered(
      for: nativeNameDeclaration(of: action) ?? action.names.identifier()
    )
    if fileName == nil,
      let first = parameterEntries.first {
      fileName = source(
        for: first.type,
        referenceLookup: externalReferenceLookup,
        identifierIndex: &identifierIndex
      )
    }
    if fileName == nil,
      let specified = action.returnValue {
      fileName = source(
        for: specified,
        referenceLookup: externalReferenceLookup,
        identifierIndex: &identifierIndex
      )
    }

    var nativeRequirements: UniqueDeclaration?
    var nativeCondition: String?
    if let native = nativeImplementation(of: action) {
      if !isAbsorbedMember {
        nativeRequirements = source(
          for: native.requiredDeclarations,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex,
          alreadyHandled: &alreadyHandledNativeRequirements
        ).map { UniqueDeclaration(full: $0, uniquenessDefinition: $0) }
      }
      if let condition = native.condition {
        nativeCondition = condition
      } else {
        return nativeRequirements.map { requirements in
          OutputDeclaration(
            declaration: requirements,
            idiomaticLocation: fileName ?? emptyReturnTypeForActionType
          )
        }
      }
    }
    guard !hasBeenRelocated else {
      return nil
    }

    guard let actionImplementation = action.implementation else {
      // creation
      return nil
    }

    var name = nativeName(of: action, referenceLookup: externalReferenceLookup)
    ?? capLengthOf(
      identifier: sanitize(
        identifier: action.globallyUniqueIdentifier(referenceLookup: externalReferenceLookup),
        leading: true,
        entire: true
      ),
      index: &identifierIndex
    )
    let isOverride = nativeIsOverride(action: action)
    let isProperty = nativeIsProperty(action: action)
    let isInitializer = nativeIsInitializer(action: action)

    var parentType: String?
    var isMutating = false
    var extendsFirstParameter: Bool = false
    if nativeIsMember(action: action),
       !isInitializer,
       !nativeIsStaticMember(action: action) {
      if !isAbsorbedMember,
        extensionsUseFirstParameter {
        extendsFirstParameter = true
      } else {
        let first = parameterEntries.removeFirst()
        isMutating = first.passage == .through
        parentType = source(
          for: first.type,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
      }
    }
    let parameters: String = parameterEntries
      .map({ thing in
        return source(
          for: thing,
          referenceLookup: externalReferenceLookup,
          identifierIndex: &identifierIndex
        )
      })
      .joined(separator: ", ")
    let parameterNames = parameterEntries
      .lazy.map({ self.name(of: $0) })
      .joined(separator: ", ")

    let returnValue: String?
    if let specified = action.returnValue {
      let resultType = source(
        for: specified,
        referenceLookup: externalReferenceLookup,
        identifierIndex: &identifierIndex
      )
      if isInitializer {
        parentType = resultType
        returnValue = nil
      } else {
        returnValue = resultType
      }
    } else {
      returnValue = emptyReturnType
    }
    var isStatic = false
    if nativeIsStaticMember(action: action) {
      let indicatedType = parentTypeOfStaticMember(nameDeclaration: name)
      name.unicodeScalars.removeFirst(indicatedType.count)
      name.unicodeScalars.removeFirst(staticMemberInfix!.count)
      if indicatedType == staticMemberInferredType.map({ String($0) }) {
        parentType = returnValue
      } else {
        parentType = indicatedType
      }
      isStatic = true
    }
    if let parentType = parentType {
      fileName = parentType
    }

    let returnSection = returnValue.flatMap({ self.returnSection(with: $0, isProperty: isProperty) })

    let access = accessModifier(
      for: action.access,
      memberScope: false,
      mode: mode
    )

    let coverageRegistration: String?
    if mode.hasTestCoverage,
      let identifier = action.coverageRegionIdentifier(),
      let index = coverageIndex[identifier] {
      coverageRegistration = "\(indent)\(self.coverageRegistration(index: index))"
    } else {
      coverageRegistration = nil
    }
    var earlyReturnOpportunity = false
    var clashAvoidanceCounter = 0
    var extractedAnonymousFunctions: [String] = []
    var captures: [Capture]? = nil
    let implementation = splitFunctionImplementationIfTooLong(
      implementation: source(
        for: actionImplementation.statements,
        context: action,
        localLookup: [],
        earlyReturnOpportunity: &earlyReturnOpportunity,
        coverageIndex: coverageIndex,
        clashAvoidanceCounter: &clashAvoidanceCounter,
        anonymousCounter: &anonymousCounter,
        extractedAnonymousFunctions: &extractedAnonymousFunctions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        referenceLookup: externalReferenceLookup
          + [action.parameterReferenceDictionary(externalLookup: externalReferenceLookup)],
        inliningLevel: 0,
        inliningArguments: [:],
        mode: mode,
        identifierIndex: &identifierIndex,
        indentationLevel: 0,
        captures: &captures
      ),
      indent: self.indent,
      subcall: { disambiguator, extraParameters in
        let extra = extraParameters.map({ ", \($0)" }) ?? ""
        return "\(name)\(disambiguator)(\(parameterNames)\(extra))"
      },
      subdeclaration: { disambiguator, extraParameters in
        let access = self.accessModifier(
          for: .unit,
          memberScope: parentType != nil,
          mode: mode
        ).map({ "\($0) " }) ?? ""
        let extra = extraParameters.map({ ", \($0)" }) ?? ""
        let returnValue = returnSection ?? ""
        return "\(access)\(actionContinuationKeyword!) \(name)\(disambiguator)(\(parameters)\(extra))\(returnValue)"
      }
    )
    let constructedDeclaration = actionDeclaration(
      name: name,
      parameters: parameters,
      returnSection: returnSection,
      accessModifier: access,
      coverageRegistration: coverageRegistration,
      implementation: implementation,
      parentType: parentType,
      extendsFirstParameter: extendsFirstParameter,
      isStatic: isStatic,
      isMutating: isMutating,
      isAbsorbedMember: isAbsorbedMember,
      isOverride: isOverride,
      propertyInstead: isProperty,
      initializerInstead: isInitializer,
      extractedDeclarations: extractedAnonymousFunctions
    )
    let branched = branchedCompilation(
      condition: nativeCondition,
      nativeRequirements: nativeRequirements?.full,
      declaration: constructedDeclaration.full
    )
    return OutputDeclaration(
      declaration: UniqueDeclaration(
        full: branched ?? constructedDeclaration.full,
        uniquenessDefinition: constructedDeclaration.uniquenessDefinition
      ),
      idiomaticLocation: fileName ?? emptyReturnTypeForActionType
    )
  }
  static var actualFunctionImplementationSizeLimit: Int? {
    var result = Int.max
    if let file = fileSizeLimit {
      result = min(result, file / 2)
    }
    if let implementation = functionImplementationSizeLimit {
      result = min(result, implementation)
    }
    return result == Int.max ? nil : result
  }
  static func splitFunctionImplementationIfTooLong(
    implementation: [String],
    indent: String,
    subcall: (String, String?) -> String,
    subdeclaration: (String, String?) -> String
  ) -> [String] {
    guard let maximumGroupLength = actualFunctionImplementationSizeLimit else {
      return implementation.map { "\(indent)\($0)" }
    }
    let indentLength = indent.utf8.count
    let subcallLength = 1 + indentLength + subcall("0", nil).utf8.count + 1

    var groups: [[String]] = []
    var remainder = implementation[...]
    var accumulatedBytes = 0
    while !remainder.isEmpty {
      var next: [String] = [remainder.removeFirst()]
      while remainder.first?.first == " " || remainder.first?.first == "}" {
        next.append(remainder.removeFirst())
      }
      let nextLength = next.reduce(0, { $0 + 1 + indentLength + $1.count })
      if !groups.isEmpty,
        accumulatedBytes + nextLength + subcallLength < maximumGroupLength {
        groups[groups.indices.last!].append(contentsOf: next)
        accumulatedBytes += nextLength
      } else {
        groups.append(next)
        accumulatedBytes = nextLength
      }
    }

    if groups.isEmpty {
      return []
    }
    var locals: [String] = []
    var result = groups.removeFirst().map { line in
      if let keyword = localConstantKeyword {
        if line.hasPrefix("\(keyword) ") {
          locals.append(line)
        }
      }
      return "\(indent)\(line)"
    }
    for (index, group) in groups.enumerated() {
      var toPass: [String] = []
      var toReceive: [String] = []
      for local in locals {
        var disecting = String(local.dropFirst(4))
        disecting = disecting.components(separatedBy: " = ").first ?? disecting
        toReceive.append(parameter(toContinueLocal: disecting))
        toPass.append(disecting.components(separatedBy: ": ").first ?? disecting)
      }
      let passing = toPass.isEmpty ? nil : toPass.joined(separator: ", ")
      let receiving = toReceive.isEmpty ? nil : toReceive.joined(separator: ", ")
      result.append(contentsOf: [
        "\(indent)return \(subcall(String(index), passing))",
        "}",
        "",
        "\(subdeclaration(String(index), receiving)) {",
      ])
      for line in group {
        result.append(contentsOf: [
          "\(indent)\(line)",
        ])
      }
    }
    return result
  }

  static func identifier(for test: TestIntermediate, leading: Bool, entire: Bool) -> String {
    return test.location.lazy.enumerated()
      .map({ sanitize(identifier: $1.identifier(), leading: leading && $0 == 0, entire: entire && test.location.count == 1) })
      .joined(separator: "_")
  }

  static func source(
    of test: TestIntermediate,
    coverageIndex: [UnicodeText: Int],
    anonymousCounter: inout Int,
    alreadyHandledPassableWrappers: inout Set<String>,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]],
    implementation generatedImplementation: inout [String]
  ) -> OutputDeclaration<String> {
    var earlyReturnOpportunity = false
    var clashAvoidanceCounter = 0
    var extractedAnonymousFunctions: [String] = []
    var captures: [Capture]? = nil
    let implementation = source(
      for: test.statements.statements,
      context: nil,
      localLookup: [],
      earlyReturnOpportunity: &earlyReturnOpportunity,
      coverageIndex: coverageIndex,
      clashAvoidanceCounter: &clashAvoidanceCounter,
      anonymousCounter: &anonymousCounter,
      extractedAnonymousFunctions: &extractedAnonymousFunctions,
      alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
      referenceLookup: referenceLookup,
      inliningLevel: 0,
      inliningArguments: [:],
      mode: .testing,
      identifierIndex: &identifierIndex,
      indentationLevel: 0,
      captures: &captures
    )
    generatedImplementation = implementation
    return OutputDeclaration(
      declaration: actionDeclaration(
        name: capLengthOf(identifier: "run_\(identifier(for: test, leading: false, entire: false))", index: &identifierIndex),
        parameters: "",
        returnSection: emptyReturnType.flatMap({ self.returnSection(with: $0, isProperty: false) }),
        accessModifier: nil,
        coverageRegistration: nil,
        implementation: implementation,
        parentType: nil,
        extendsFirstParameter: false,
        isStatic: false,
        isMutating: false,
        isAbsorbedMember: false,
        isOverride: false,
        propertyInstead: false,
        initializerInstead: false,
        extractedDeclarations: extractedAnonymousFunctions
      ).full,
      idiomaticLocation: emptyReturnTypeForActionType
    )
  }

  static func call(
    test: TestIntermediate,
    identifierIndex: inout [String: [String: Int]],
    ordinal: Int
  ) -> [String] {
    let name = capLengthOf(identifier: "run_\(identifier(for: test, leading: false, entire: false))", index: &identifierIndex)
    return [
      register(test: "\(test.identifier()) (\(name))", ordinal: ordinal),
      statement(expression: "\(name)()")
    ]
  }

  static func nativeImports(for referenceDictionary: ReferenceDictionary) -> Set<ImportIntermediate> {
    var imports: Set<ImportIntermediate> = []
    for thing in referenceDictionary.allThings() {
      for requiredImport in nativeType(of: thing)?.requiredImports ?? [] {
        imports.insert(requiredImport)
      }
    }
    for action in referenceDictionary.allActions() {
      for requiredImport in nativeImplementation(of: action.value)?.requiredImports ?? [] {
        imports.insert(requiredImport)
      }
    }
    return imports
  }

  static func coverageRegions(for module: ModuleIntermediate) -> Set<UnicodeText> {
    let moduleReferenceLookup = module.referenceDictionary
    let actionRegions: [UnicodeText] = moduleReferenceLookup.allActions()
      .lazy.filter({ $0.value.deservesTesting })
      .lazy.flatMap({ copyReducing in
        let action = copyReducing.value
        return action.allCoverageRegionIdentifiers(
          skippingSubregions: nativeImplementation(of: action) != nil)
      })
    let choiceRegions: [UnicodeText] = moduleReferenceLookup.allAbilities()
      .lazy.flatMap({ $0.allDefaults() })
      .lazy.flatMap({ action in
        return action.allCoverageRegionIdentifiers(
          skippingSubregions: nativeImplementation(of: action) != nil
        )
      })
    return Set([
      actionRegions,
      choiceRegions
    ].joined())
  }

  static func source(
    for requirement: NativeRequirementImplementationIntermediate,
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]]
  ) -> String {
    var line = ""
    for index in requirement.textComponents.indices {
      line.append(contentsOf: String(requirement.textComponents[index]))
      if index != requirement.textComponents.indices.last {
        let parameter = requirement.parameters[index]
        var type = source(
          for: parameter.resolvedType!,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex
        )
        if parameter.sanitizedForIdentifier {
          type = identifierPrefix(for: type)
        }
        line.append(contentsOf: type)
      }
    }
    return line
  }
  static func source(
    for nativeRequirements: [NativeRequirementImplementationIntermediate],
    referenceLookup: [ReferenceDictionary],
    identifierIndex: inout [String: [String: Int]],
    alreadyHandled: inout Set<String>
  ) -> String? {
    var result: [String] = []
    for declaration in nativeRequirements {
      let unadjustedRequirement = source(
        for: declaration,
        referenceLookup: referenceLookup,
        identifierIndex: &identifierIndex
      )
      let requirement = nativeRequirementsRequiringAdjustment[unadjustedRequirement] ?? unadjustedRequirement
      if alreadyHandled.insert(requirement).inserted,
        !isAlgorithmicallyPreexistingNativeRequirement(source: requirement) {
        result.append(requirement)
      }
    }
    if result.isEmpty {
      return nil
    } else {
      return result.joined(separator: "\n")
    }
  }

  static func addTypesSource(
    to files:  inout ParallelFiles,
    for module: ModuleIntermediate,
    moduleWideImports: [ReferenceDictionary],
    mode: CompilationMode,
    libraryName: String,
    identifierIndex: inout [String: [String: Int]],
    relocatedActions: inout Set<String>,
    alreadyHandledPassableWrappers: inout Set<String>,
    alreadyHandledDeclarations: inout Set<String>,
    alreadyHandledNativeRequirements: inout Set<String>,
    coverageIndex: [UnicodeText: Int],
    anonymousCounter: inout Int,
    modulesToSearchForMembers: [ModuleIntermediate]
  ) {
    let moduleReferenceLookup = moduleWideImports + [module.referenceDictionary]
    let allThings = module.referenceDictionary.allThings(
      sorted: true,
      adjustingOrderForInterdependency: true
    )
    for thing in allThings {
      if let declaration = self.declaration(
        for: thing,
        externalReferenceLookup: moduleReferenceLookup,
        mode: mode,
        identifierIndex: &identifierIndex,
        relocatedActions: &relocatedActions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        alreadyHandledNativeRequirements: &alreadyHandledNativeRequirements,
        coverageIndex: coverageIndex,
        anonymousCounter: &anonymousCounter,
        modulesToSearchForMembers: modulesToSearchForMembers
      ) {
        if alreadyHandledDeclarations.insert(declaration.declaration).inserted {
          let file = supportsMultiFileMode && !mode.singleFileMode
            ? declaration.idiomaticLocation
            : mainSourceFileName(libraryName: libraryName)
          files[file].appendSeparatorLine()
          files[file].append(declaration.declaration)
        }
      }
    }
  }

  static func addActionsSource(
    to files:  inout ParallelFiles,
    for module: ModuleIntermediate,
    mode: CompilationMode,
    libraryName: String,
    moduleWideImports: [ReferenceDictionary],
    relocatedActions: Set<String>,
    alreadyHandledPassableWrappers: inout Set<String>,
    alreadyHandledNativeRequirements: inout Set<String>,
    alreadyHandledActionDeclarations: inout Set<String>,
    coverageIndex: [UnicodeText: Int],
    anonymousCounter: inout Int,
    identifierIndex: inout [String: [String: Int]],
    testImplementations: inout Set<[String]>
  ) {
    let moduleReferenceLookup = module.referenceDictionary
    let referenceLookup = moduleWideImports + [moduleReferenceLookup]
    let allActions = moduleReferenceLookup.allActions(sorted: true)
    if needsForwardDeclarations {
      for copyReducing in allActions {
        let action = copyReducing.value
        if !action.isFlow {
          if let declaration = forwardDeclaration(
            for: action,
            referenceLookup: referenceLookup,
            identifierIndex: &identifierIndex
          ) {
            let file = supportsMultiFileMode && !mode.singleFileMode
              ? declaration.idiomaticLocation
              : mainSourceFileName(libraryName: libraryName)
            files[file].appendSeparatorLine()
            files[file].append(declaration.declaration)
          }
        }
      }
    }
    for copyReducing in allActions {
      let action = copyReducing.value
      if !action.isFlow {
        if let declaration = self.declaration(
          for: action,
          externalReferenceLookup: referenceLookup,
          mode: mode,
          identifierIndex: &identifierIndex,
          isAbsorbedMember: false,
          hasBeenRelocated: relocatedActions
            .contains(String(action.globallyUniqueIdentifier(referenceLookup: referenceLookup))),
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          alreadyHandledNativeRequirements: &alreadyHandledNativeRequirements,
          coverageIndex: coverageIndex,
          anonymousCounter: &anonymousCounter
        ) {
          if alreadyHandledActionDeclarations
            .insert(declaration.declaration.uniquenessDefinition).inserted {
            let file = supportsMultiFileMode && !mode.singleFileMode
              ? declaration.idiomaticLocation
              : mainSourceFileName(libraryName: libraryName)
            files[file].appendSeparatorLine()
            files[file].append(declaration.declaration.full)
          }
        }
      }
    }
    if mode.hasTestCoverage {
      let allTests = module.allTests(sorted: true)
      for test in allTests {
        var implementation: [String] = []
        let declaration = source(
          of: test,
          coverageIndex: coverageIndex,
          anonymousCounter: &anonymousCounter,
          alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
          referenceLookup: referenceLookup,
          identifierIndex: &identifierIndex,
          implementation: &implementation
        )
        let file = supportsMultiFileMode && !mode.singleFileMode
          ? declaration.idiomaticLocation
          : mainSourceFileName(libraryName: libraryName)
        files[file].appendSeparatorLine()
        files[file].append(declaration.declaration)
      }
    }
  }

  static func source(
    for modules: [ModuleIntermediate],
    mode: CompilationMode,
    libraryName: String,
    originalTestCoverageRegions: Set<UnicodeText>,
    moduleWideImports: [ModuleIntermediate]
  ) -> ParallelFiles {
    let moduleWideImportDictionary = moduleWideImports.map { $0.referenceDictionary }
    var alreadyHandledPassableWrappers: Set<String> = []
    var alreadyHandledDeclarations: Set<String> = []
    var alreadyHandledNativeRequirements: Set<String> = preexistingNativeRequirements
    var anonymousCounter: Int = 0

    var files = ParallelFiles(fileNameLengthLimit: fileNameLengthLimit)
    let multiFileMode = supportsMultiFileMode && !mode.singleFileMode
    let mainFile = mainSourceFileName(libraryName: libraryName)

    files.fileSettings = fileSettings

    var imports: Set<ImportIntermediate> = []
    for module in modules {
      imports.formUnion(nativeImports(for: module.referenceDictionary))
    }
    imports.formUnion(importsNeededByDeadEnd)
    imports.formUnion(importsNeededByTestScaffolding)
    files.imports = imports.sorted().map({ importTarget in
      return statementImporting(importTarget.name, condition: importTarget.condition)
    })

    var coverageIndex: [UnicodeText: Int] = [:]
    if mode.hasTestCoverage {
      let currentTestVariableFile = multiFileMode
        ? self.currentTestVariableFile
        : mainFile
      files[currentTestVariableFile].appendSeparatorLine()
      files[currentTestVariableFile].append(currentTestVariable)
      let coverageRegionIndexFile = multiFileMode
        ? self.coverageRegionIndexFile
        : mainFile
      files[coverageRegionIndexFile].appendSeparatorLine()
      let regions = originalTestCoverageRegions
        .sorted(by: { $0.lexicographicallyPrecedes($1) })
      for (index, region) in regions.enumerated() {
        coverageIndex[region] = index
      }
      files[coverageRegionIndexFile].append(
        contentsOf: coverageRegionIndex(regions: regions.map({ sanitize(stringLiteral: $0) }))
      )
      files[coverageRegionIndexFile].append(contentsOf: registerCoverageAction)
    }

    var identifierIndex: [String: [String: Int]] = [:]
    var relocatedActions: Set<String> = []
    for module in modules {
      addTypesSource(
        to: &files,
        for: module,
        moduleWideImports: moduleWideImportDictionary,
        mode: mode,
        libraryName: libraryName,
        identifierIndex: &identifierIndex,
        relocatedActions: &relocatedActions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        alreadyHandledDeclarations: &alreadyHandledDeclarations,
        alreadyHandledNativeRequirements: &alreadyHandledNativeRequirements,
        coverageIndex: coverageIndex,
        anonymousCounter: &anonymousCounter,
        modulesToSearchForMembers: modules
      )
    }

    if let verification = verificationScaffolding {
      let verificationScaffoldingFile = multiFileMode
        ? self.verificationScaffoldingFile
        : mainFile
      files[verificationScaffoldingFile].appendSeparatorLine()
      files[verificationScaffoldingFile].append(contentsOf: verification)
    }
    var alreadyHandledActionDeclarations: Set<String> = []
    var testImplementations: Set<[String]> = []
    for module in modules {
      addActionsSource(
        to: &files,
        for: module,
        mode: mode,
        libraryName: libraryName,
        moduleWideImports: moduleWideImportDictionary,
        relocatedActions: relocatedActions,
        alreadyHandledPassableWrappers: &alreadyHandledPassableWrappers,
        alreadyHandledNativeRequirements: &alreadyHandledNativeRequirements,
        alreadyHandledActionDeclarations: &alreadyHandledActionDeclarations,
        coverageIndex: coverageIndex,
        anonymousCounter: &anonymousCounter,
        identifierIndex: &identifierIndex,
        testImplementations: &testImplementations
      )
    }

    if mode.hasTestCoverage {
      var allTests: [TestIntermediate] = []
      for module in modules {
        allTests.append(contentsOf: module.allTests(sorted: true))
      }
      let testSummaryFile = multiFileMode
        ? self.testSummaryFile
        : mainFile
      files[testSummaryFile].appendSeparatorLine()
      let testCalls = splitFunctionImplementationIfTooLong(
        implementation: allTests.enumerated().flatMap({ (index, test) in
          return call(test: test, identifierIndex: &identifierIndex, ordinal: index + 1)
        }),
        indent: self.indent,
        subcall: { "test\($0)(\($1 ?? ""))" },
        subdeclaration: { "\(actionContinuationKeyword!) test\($0)(\($1 ?? ""))" }
      )
      files[testSummaryFile].append(contentsOf: testSummary(testCalls: testCalls))
    }

    return files
  }

  static func splitLongFile(_ file: String) -> [String] {
    var lines = (file.components(separatedBy: "\n") as [String])[...]
    let importLines = Array(lines.prefix(while: { $0.hasPrefix("import") }))
    lines.removeFirst(importLines.count)
    let imports = importLines.joined(separator: "\n")
    let importsLength = imports.utf8.count

    var files: [String] = []
    var accumulatedBytes = importsLength
    while !lines.isEmpty {
      let sectionLines: [String]
      if let nextBreak = lines.indices.dropFirst().first(where: { index in
        if lines[index] == "",
           let next = lines[index...].dropFirst().first,
           let startingCharacter = next.first,
           startingCharacter != " " {
          return true
        } else {
          return false
        }
      }) {
        sectionLines = Array(lines[..<nextBreak])
      } else {
        sectionLines = Array(lines)
      }
      lines.removeFirst(sectionLines.count)
      let section = "\n" + sectionLines.joined(separator: "\n")
      let sectionLength = section.utf8.count
      if !files.isEmpty,
        accumulatedBytes + sectionLength < fileSizeLimit! {
        accumulatedBytes += sectionLength
      } else {
        files.append(imports)
        accumulatedBytes = importsLength + sectionLength
      }
      files[files.indices.last!].append(contentsOf: section)
    }
    return files.map { postprocessFileSplit($0) }
  }
  static func postprocessFileSplit(_ file: String) -> String {
    return file
  }

  static func preparedDirectory(for package: Package) -> URL {
    return package.constructionDirectory
      .appendingPathComponent(self.directoryName)
  }
  static func productsDirectory(for package: Package) -> URL {
    return package.productsDirectory
      .appendingPathComponent(self.directoryName)
  }

  static func prepare(
    package: Package,
    mode: CompilationMode,
    entryPoints: Set<UnicodeText>? = nil,
    location: URL? = nil,
    shims: String? = nil,
    reportProgress: @escaping (String) -> Void
  ) throws {
    let sourceModules = try package.modules()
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
          packageURL: package.location
        )
      )
    }

    var testCoverageRegions: Set<UnicodeText> = []
    if mode.hasTestCoverage {
      for module in builtModules {
        testCoverageRegions.formUnion(
          self.coverageRegions(
            for: module
          )
        )
      }
    }

    let performRemoval: Bool
    var requiredComponents: Set<UnicodeText>
    switch mode.includedComponents {
    case .all:
      performRemoval = false
      requiredComponents = []
    case .unique:
      performRemoval = true
      requiredComponents = []
      for module in builtModules {
        module.addIdentifiersRequiredForUniqueInclusionMode(
          to: &requiredComponents,
          externalReferenceLookup: getSayingModuleInCurrentState().map({ [$0.referenceDictionary] }) ?? [],
          platform: Self.self
        )
      }
    case .reachable:
      performRemoval = true
      guard let entries = entryPoints else {
        fatalError("General reachability checks without specifying entry points are not implemented yet.")
      }
      requiredComponents = entries
    }
    if performRemoval {
      for index in builtModules.indices.reversed() {
        builtModules[index].removeUnreachable(
          fromEntryPoints: &requiredComponents,
          externalReferenceLookup: getSayingModuleInCurrentState().map({ [$0.referenceDictionary] }) ?? [],
          platform: Self.self
        )
      }
      if !requiredComponents.isEmpty {
        throw CompilationError.missingEntryPoints(
          requiredComponents.sorted(by: { $0.lexicographicallyPrecedes($1) })
        )
      }
    }

    let libraryName = "Saying" // Placeholder; nothing else can be built yet anyway.

    let mainFile = mainSourceFileName(libraryName: libraryName)
    var source: ParallelFiles = self.source(
      for: builtModules,
      mode: mode,
      libraryName: libraryName,
      originalTestCoverageRegions: testCoverageRegions,
      moduleWideImports: getSayingModuleInCurrentState().map({ [$0] }) ?? []
    )

    if mode.hasTestCoverage {
      if let entryPoint = testEntryPoint() {
        let multiFileMode = supportsMultiFileMode && !mode.singleFileMode
        let testEntryPointFile = multiFileMode
          ? self.testEntryPointFile
          : mainFile
        source[testEntryPointFile].appendSeparatorLine()
        source[testEntryPointFile].append(contentsOf: entryPoint)
      }
    }

    let outputDirectoryLocation: URL
    switch mode {
    case .release, .scaffolding:
      outputDirectoryLocation = location ?? productsDirectory(for: package)
    case .dependency, .debugging, .testing, .export:
      outputDirectoryLocation = location ?? preparedDirectory(for: package)
    }
    var outputDirectory = Cache(
      location: outputDirectoryLocation,
      reportProgress: reportProgress,
      ignoredSubdirectories: self.ignoredDirectories
    )

    let sourceSubdirectory = self.sourceSubdirectory(mode: mode, libraryName: libraryName)

    var completedSource = source.completed()
    var toSanitize: [Unicode.Scalar] = []
    if case .scaffolding = mode {
      // So Windows can check out the repository.
      toSanitize = ["<", ">"]
    } else if self == CSharp.self || self == Kotlin.self {
      // Currently built only by passing through action artifacts, which requires sanitization.
      toSanitize = ["<", ">", "?"]
    }
    if !toSanitize.isEmpty {
      var sanitized: [String: String] = [:]
      for unsanitizedName in completedSource.keys.sorted() {
        let contents = completedSource[unsanitizedName]!
        var sanitizedName = unsanitizedName
        for scalar in toSanitize {
          sanitizedName = sanitizedName.replacingOccurrences(of: "\(scalar)", with: "_")
        }
        var disambiguator: Int = 1
        var disambiguated = sanitizedName
        while sanitized[disambiguated] != nil {
          disambiguator += 1
          disambiguated = "\(sanitizedName)\(disambiguator)"
        }
        sanitized[disambiguated] = contents
      }
      completedSource = sanitized
    }
    for (name, contents) in completedSource {
      if let limit = fileSizeLimit,
         contents.utf8.count > limit {
        let split = splitLongFile(contents)
        let baseName = sourceSubdirectory + [name]
        for (index, part) in split.enumerated() {
          try outputDirectory.update(
            baseName.appendingToFileName("\(index + 1).\(sourceFileExtension)"),
            to: part
          )
        }
      } else {
        try outputDirectory.update(
          (sourceSubdirectory + [name]).appendingToFileName(".\(sourceFileExtension)"),
          to: contents
        )
      }
    }

    try createOtherProjectContainerFiles(
      projectDirectory: &outputDirectory,
      mode: mode,
      libraryName: libraryName
    )

    if let shims = shims {
      try outputDirectory.update(
        ["Sources", "Saying", "Shims.swift"],
        to: shims
      )
    }
    try outputDirectory.removeStale()
  }
}
