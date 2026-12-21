import Saying

struct ModuleIntermediate {
  var referenceDictionary = ReferenceDictionary(scope: .unit)
  var uses: [UseIntermediate] = []
  var useTests: [TestIntermediate] = []
  var distantUseRequirements: [DistantRequiredUse] = []
  var extensions: [ExtensionIntermediate] = []
  var tests: [TestIntermediate] = []
  var languageNodes: [ParsedUninterruptedIdentifier] = []
}

extension ModuleIntermediate {
  func allTests(sorted: Bool = false) -> [TestIntermediate] {
    if !sorted {
      return tests
    } else {
      var dictionary: [UnicodeText: TestIntermediate] = [:]
      for entry in tests {
        dictionary[entry.identifier()] = entry
      }
      let result = dictionary.keys.sorted(by: { $0.lexicographicallyPrecedes($1) }).map({ dictionary[$0]! })
      assert(result.count == tests.count, "Tests dropped due to overlapping identifiers.")
      return result
    }
  }
}

extension ModuleIntermediate {

  mutating func add(file: ParsedDeclarationList, includeDocumentation: DocumentationInclusion) throws {
    languageNodes.append(contentsOf: file.findAllLanguageReferences())
    var errors: [ConstructionError] = []
    let baseNamespace: [Set<UnicodeText>] = []
    for declaration in file.declarations {
      switch declaration {
      case .language(let languageNode):
        if AccessIntermediate(languageNode.access) < .clients {
          errors.append(ConstructionError.restrictedLanguage(languageNode))
        }
        referenceDictionary.add(language: languageNode.name.identifierText())
      case .thing(let thingNode):
        let thing = try Thing.construct(
          thingNode,
          namespace: baseNamespace,
          includeDocumentation: includeDocumentation
        ).get()
        errors.append(contentsOf: referenceDictionary.add(thing: thing).map({ .redeclaredIdentifier($0) }))
      case .enumeration(let enumeration):
        let thing = try Thing.construct(
          enumeration,
          namespace: baseNamespace,
          includeDocumentation: includeDocumentation
        ).get()
        errors.append(contentsOf: referenceDictionary.add(thing: thing).map({ .redeclaredIdentifier($0) }))
      case .action(let actionNode):
        let action = try ActionIntermediate.construct(
          actionNode,
          namespace: baseNamespace,
          includeDocumentation: includeDocumentation
        ).get()
        errors.append(contentsOf: referenceDictionary.add(action: action).map({ .redeclaredIdentifier($0) }))
      case .ability(let abilityNode):
        let ability = try Ability.construct(
          abilityNode,
          namespace: baseNamespace,
          includeDocumentation: includeDocumentation
        ).get()
        errors.append(contentsOf: referenceDictionary.add(ability: ability).map({ .redeclaredIdentifier($0) }))
      case .use(let use):
        let intermediate = try UseIntermediate.construct(
          use,
          namespace: baseNamespace,
          includeDocumentation: includeDocumentation
        ).get()
        uses.append(intermediate)
      case .extensionSyntax(let extensionSyntax):
        let intermediate = try ExtensionIntermediate.construct(
          extensionSyntax,
          namespace: baseNamespace,
          includeDocumentation: includeDocumentation
        ).get()
        extensions.append(intermediate)
      }
    }
    if !errors.isEmpty {
      throw ErrorList(errors)
    }
  }

  mutating func resolveExtensions() throws {
    var errors: [ReferenceError] = []
    for extensionBlock in extensions {
      let identifier = extensionBlock.ability
      guard let ability = referenceDictionary.lookupAbility(identifier: identifier) else {
        errors.append(.noSuchAbility(name: identifier, reference: extensionBlock.declaration.ability))
        continue
      }
      let abilityIdentifier = ability.names.identifier()

      var extensionTypes: [UnicodeText: UnicodeText] = [:]
      for (index, parameter) in ability.parameters.ordered(for: extensionBlock.ability).enumerated() {
        let argument = extensionBlock.arguments[index]
        extensionTypes[argument.identifier] = parameter.names.identifier()
      }

      for thing in extensionBlock.things {
        referenceDictionary.modifyAbility(
          identifier: abilityIdentifier,
          transformation: { ability in
            ability.provisionThings.append(
              thing.resolvingExtensionContext(typeLookup: extensionTypes)
            )
          }
        )
      }
      for action in extensionBlock.actions {
        referenceDictionary.modifyAbility(
          identifier: abilityIdentifier,
          transformation: { ability in
            ability.provisionActions.append(
              action.resolvingExtensionContext(typeLookup: extensionTypes)
            )
          }
        )
      }
      for use in extensionBlock.uses {
        referenceDictionary.modifyAbility(
          identifier: abilityIdentifier,
          transformation: { ability in
            ability.provisionUses.append(
              use.resolvingExtensionContext(typeLookup: extensionTypes)
            )
          }
        )
      }
    }

    if !errors.isEmpty {
      throw ErrorList(errors)
    }
  }

  mutating func resolveUses(
    externalLookup: [ReferenceDictionary],
    testedUses: inout Set<HashableSourceLocation>
  ) throws {
    var errors: [ReferenceError] = []
    var nestedUses: [UseIntermediate] = []
    for use in uses {
      resolve(
        use,
        externalLookup: externalLookup,
        nestedUses: &nestedUses,
        testedUses: &testedUses,
        isDuplicate: false,
        errors: &errors
      )
    }
    self.uses.append(contentsOf: nestedUses)
    if !errors.isEmpty {
      throw ErrorList(errors)
    }
  }
  mutating func resolve(
    _ use: UseIntermediate,
    externalLookup: [ReferenceDictionary],
    nestedUses: inout [UseIntermediate],
    testedUses: inout Set<HashableSourceLocation>,
    isDuplicate: Bool,
    errors: inout [ReferenceError]
  ) {
    let identifier = use.ability
    guard let ability = (externalLookup + [referenceDictionary])
      .lookupAbility(identifier: identifier) else {
      errors.append(.noSuchAbility(name: identifier, reference: use.declaration.use))
      return
    }

    var useTypes: [UnicodeText: ParsedTypeReference] = [:]
    for (index, parameter) in ability.parameters.ordered(for: use.ability).enumerated() {
      let argument = use.arguments[index]
      for name in parameter.names {
        useTypes[name] = argument
      }
    }
    let specializationNamespace: [Set<UnicodeText>] = ability.parameters
      .ordered(for: ability.names.identifier())
      .flatMap({ parameter in
        let components: [UnicodeText] = useTypes[parameter.names.identifier()]!
          .unresolvedGloballyUniqueIdentifierComponents()
        return components.map({ Set([$0]) })
      })

    for requirement in ability.requiredAbilities {
      distantUseRequirements.append(
        DistantRequiredUse(
          requiredAbility: requirement.specializing(for: use, typeLookup: useTypes),
          dependentUse: use.declaration
        )
      )
    }

    var prototypeActions = use.actions
    for requirement in ability.requirements.values.lazy.flatMap({ $0.values }).flatMap({ $0.values }) {
      if let provisionIndex = prototypeActions.firstIndex(where: { action in
        return action.parameters.match(requirement: requirement.parameters, typeLookup: useTypes)
          && action.returnValue?.key == requirement.returnValue?.specializing(typeLookup: useTypes).key
      }) {
        let provision = prototypeActions.remove(at: provisionIndex)
        switch provision.merging(
          requirement: requirement,
          useAccess: use.access,
          typeLookup: useTypes,
          specializationNamespace: specializationNamespace,
          intoExtensionAsDuplicate: isDuplicate
        ) {
        case .success(let new):
          _ = referenceDictionary.add(action: new)
        case .failure(let error):
          errors.append(contentsOf: error.errors)
        }
      } else if let provision = ability.defaults[requirement.names.identifier()]?[requirement.signature(orderedFor: requirement.names.identifier()).map({ $0.key })]?[requirement.returnValue?.key] {
        let specialized = provision.specializing(
          for: use,
          typeLookup: useTypes,
          specializationNamespace: specializationNamespace,
          intoExtensionAsDuplicate: isDuplicate
        )
        _ = referenceDictionary.add(action: specialized)
      } else {
        errors.append(.unfulfilledRequirement(name: requirement.names, use.declaration))
        continue
      }
    }
    for remaining in prototypeActions {
      errors.append(.noSuchRequirement(remaining.declaration! as! ParsedActionDeclaration))
    }

    for thing in ability.provisionThings {
      let specialized = thing.specializing(
        for: use,
        typeLookup: useTypes,
        specializationNamespace: specializationNamespace,
        intoExtensionAsDuplicate: false
      )
      if externalLookup.lookupThing(
        specialized.names.identifier(),
        components: specialized.parameters.ordered(
          for: specialized.names.identifier()
        ).map({ $0.resolvedType?.key ?? .simple($0.names.identifier()) })
      ) == nil {
        _ = referenceDictionary.add(thing: specialized)
      }
    }
    for action in ability.provisionActions {
      let specialized = action.specializing(
        for: use,
        typeLookup: useTypes,
        specializationNamespace: specializationNamespace,
        intoExtensionAsDuplicate: false
      )
      if externalLookup.lookupAction(
        specialized.names.identifier(),
        signature: specialized.signature(orderedFor: specialized.names.identifier()),
        specifiedReturnValue: specialized.returnValue
      ) == nil {
        _ = referenceDictionary.add(action: specialized)
      }
    }
    for use in ability.provisionUses {
      let isDuplicate = !testedUses.insert(use.declaration.location.hashableStartLocation).inserted
      let specialized = use.specializing(
        typeLookup: useTypes,
        specializationNamespace: specializationNamespace,
        isDuplicate: isDuplicate
      )
      resolve(
        specialized,
        externalLookup: externalLookup,
        nestedUses: &nestedUses,
        testedUses: &testedUses,
        isDuplicate: isDuplicate,
        errors: &errors
      )
      nestedUses.append(specialized)
    }
    for test in ability.documentation?.tests ?? [] {
      useTests.append(
        test.specializing(
          typeLookup: useTypes,
          specializationNamespace: specializationNamespace,
          specializationVisibility: use.access,
          intoExtensionAsDuplicate: isDuplicate
        )
      )
    }
  }

  mutating func resolveTypeIdentifiers(externalReferenceLookup: [ReferenceDictionary]) {
    referenceDictionary.resolveTypeIdentifiers(externalLookup: externalReferenceLookup)
  }

  mutating func resolveSpecializedAccess(moduleWideImports: [ModuleIntermediate]) {
    referenceDictionary.resolveSpecializedAccess(externalLookup: moduleWideImports.map({ $0.referenceDictionary }))
  }

  mutating func collectTests() {
    for documentation in [
      referenceDictionary.allThings().lazy.compactMap({ $0.documentation }),
      referenceDictionary.allThings().lazy.flatMap({ $0.parts.compactMap({ $0.documentation }) }),
      referenceDictionary.allThings().lazy.flatMap({ $0.cases.compactMap({ $0.documentation }) }),
      referenceDictionary.allActions().lazy.compactMap({ $0.value.documentation })
    ].joined() {
      tests.append(contentsOf: documentation.tests.lazy.filter({ !$0.fromExtension }))
    }
    for ext in extensions {
      for documentation in [
        ext.things.lazy.compactMap({ $0.documentation }),
        ext.things.lazy.flatMap({ $0.parts.compactMap({ $0.documentation }) }),
        ext.things.lazy.flatMap({ $0.cases.compactMap({ $0.documentation }) }),
        ext.actions.lazy.compactMap({ $0.documentation })
      ].joined() {
        tests.append(contentsOf: documentation.tests)
      }
    }
    tests.append(contentsOf: useTests)
  }

  mutating func resolveTypes(
    moduleWideImports: [ModuleIntermediate]
  ) {
    let parentContexts = moduleWideImports.map({ $0.referenceDictionary })
    referenceDictionary.resolveTypes(parentContexts: parentContexts)
    let externalAndModuleLookup = parentContexts + [referenceDictionary]
    for index in tests.indices {
      tests[index].statements.resolveTypes(
        context: nil,
        referenceLookup: externalAndModuleLookup,
        finalReturnValue: .none
      )
    }
  }

  func validateTransitiveAbilityRequirements(
    externalAndModuleLookup: [ReferenceDictionary],
    errors: inout [ReferenceError]
  ) {
    for requirement in distantUseRequirements {
      guard let ability = externalAndModuleLookup.lookupAbility(identifier: requirement.requiredAbility.ability) else {
        errors.append(.noSuchAbility(name: requirement.requiredAbility.ability, reference: requirement.requiredAbility.declaration.use))
        continue
      }
      if uses.contains(where: { use in
        guard ability.names.contains(use.ability) else {
          return false
        }
        for (requiredArgument, existingArgument) in zip(
          requirement.requiredAbility.arguments,
          order(
            use.arguments,
            for: ability.parameters.reordering(from: use.ability, to: requirement.requiredAbility.ability)
          )
        ) {
          if requiredArgument.key.resolving(fromReferenceLookup: externalAndModuleLookup)
            != existingArgument.key.resolving(fromReferenceLookup: externalAndModuleLookup) {
            return false
          }
        }
        return true
      }) {
        continue
      } else {
        errors.append(
          .unfulfilledAbilityRequirement(
            name: ability.names,
            reason: requirement.dependentUse.use
          )
        )
      }
    }
  }

  func validateReferences(
    moduleWideImports: [ModuleIntermediate]
  ) throws {
    var errors: [ReferenceError] = []
    let parentContexts = moduleWideImports.map({ $0.referenceDictionary })
    let externalAndModuleLookup = parentContexts + [referenceDictionary]

    validateTransitiveAbilityRequirements(
      externalAndModuleLookup: externalAndModuleLookup,
      errors: &errors
    )
    if !errors.isEmpty {
      throw ErrorList(errors) // Since these will lead to a sea of the following, obscuring the real issue.
    }

    referenceDictionary.validateReferencesAsModule(
      moduleWideImports: moduleWideImports,
      errors: &errors
    )
    for test in tests {
      let testContext = TestContext(isHidden: test.isHidden, inheritedVisibility: test.inheritedVisibility)
      test.statements.validateReferences(
        context: externalAndModuleLookup,
        testContext: testContext,
        allowTestOnly: true,
        errors: &errors
      )
    }
    for language in languageNodes {
      var identifier = language.identifierText()
      if identifier == "C" || identifier == "C♯" || identifier == "Kotlin" || identifier == "Swift" {
        continue
      }
      if String(identifier).hasSuffix(" +") {
        identifier.removeLast(2)
      }
      if !moduleWideImports.contains(where: { $0.referenceDictionary.languageIsKnown(identifier) }),
        !referenceDictionary.languageIsKnown(identifier) {
        errors.append(.noSuchLanguage(language))
      }
    }
    if !errors.isEmpty {
      throw ErrorList(errors)
    }
  }
}

extension ModuleIntermediate {
  mutating func resolveNestedReferenceCounting(externalReferenceLookup: [ReferenceDictionary]) {
    referenceDictionary.resolveNestedReferenceCounting(externalLookup: externalReferenceLookup)
  }
}

extension ModuleIntermediate {
  func addIdentifiersRequiredForUniqueInclusionMode<P>(
    to identifiers: inout Set<UnicodeText>,
    externalReferenceLookup: [ReferenceDictionary],
    platform: P.Type
  ) where P: Platform {
    let referenceLookup = externalReferenceLookup + [referenceDictionary]
    var coveredSource: Set<HashableSourceLocation> = []
    for thing in referenceDictionary.allThings(sorted: true) {
      if coveredSource.insert(thing.declaration.location.hashableStartLocation).inserted {
        for identifier in thing.requiredIdentifiers(
          moduleAndExternalReferenceLookup: referenceLookup,
          platform: platform
        ) {
          identifiers.insert(identifier)
        }
      }
    }
    for copyReducing in referenceDictionary.allActions(sorted: true) {
      let action = copyReducing.value
      if action.deservesTesting {
        var required = false
        if let declaration = action.declaration,
          coveredSource.insert(declaration.location.hashableStartLocation).inserted {
          required = true
        }
        if required {
          for identifier in action.requiredIdentifiers(
            moduleAndExternalReferenceLookup: referenceLookup,
            platform: platform
          ) {
            identifiers.insert(identifier)
          }
        }
      }
    }
    for test in allTests() {
      for identifier in test.statements.requiredIdentifiers(context: referenceLookup) {
        identifiers.insert(identifier)
      }
    }
  }
  func removingUnreachable<P>(
    fromEntryPoints entryPoints: inout Set<UnicodeText>,
    externalReferenceLookup: [ReferenceDictionary],
    platform: P.Type
  ) -> ModuleIntermediate
  where P: Platform {
    var result = self
    result.referenceDictionary.removeUnreachable(
      fromEntryPoints: &entryPoints,
      externalReferenceLookup: externalReferenceLookup,
      platform: platform
    )
    result.resolveTypeIdentifiers(externalReferenceLookup: externalReferenceLookup)
    return result
  }
  mutating func removeUnreachable<P>(
    fromEntryPoints entryPoints: inout Set<UnicodeText>,
    externalReferenceLookup: [ReferenceDictionary],
    platform: P.Type
  ) where P: Platform {
    self = removingUnreachable(
      fromEntryPoints: &entryPoints,
      externalReferenceLookup: externalReferenceLookup,
      platform: platform
    )
  }

  func listNative(for platform: Platform.Type) -> [UniqueNativeImplementation: [UnicodeText]] {
    var result: [UniqueNativeImplementation: [UnicodeText]] = [:]
    for thing in referenceDictionary.allThings() {
      if let native = platform.nativeType(of: thing) {
        UniqueNativeImplementation(native: native, declaration: thing.declaration)
          .insert(with: [], into: &result)
      }
    }
    for copyReducing in referenceDictionary.allActions() {
      let action = copyReducing.value
      if let native = platform.nativeImplementation(of: action),
        let declaration = action.declaration,
        let unique = UniqueNativeImplementation(native: native, declaration: declaration) {
        unique.insert(
          with: Set(
            action.parameters.inAnyOrder.compactMap({ parameter in
              let textComponents = referenceDictionary.lookupThing(parameter.type.key)
                .flatMap({ platform.nativeType(of: $0) })?
                .textComponents ?? []
              return textComponents.isEmpty ? nil : textComponents.joined(separator: "◌")
            })
          ),
          into: &result
        )
      }
    }
    return result
  }
}
