import Saying

struct NativeActionImplementationParameter {
  var name: UnicodeText
  var syntaxNode: ParsedUninterruptedIdentifier
  var typeInstead: ParsedTypeReference?
  var caseInstead: ParsedTypeReference?
  var text: Bool
  var unique: Bool
  var hold: Bool
  var release: Bool
  var copy: Bool
  var held: Bool
  var inlined: Bool
  var sanitizedForIdentifier: Bool
  var remainderOfScope: Bool
  var parenthesizeComplex: Bool
  var parenthesizeBraces: Bool
}

extension NativeActionImplementationParameter {

  init(
    _ parameter: ParsedUninterruptedIdentifier,
    typeInstead: ParsedTypeReference? = nil,
    caseInstead: ParsedTypeReference? = nil,
    unique: Bool = false,
    hold: Bool = false
  ) {
    name = parameter.identifierText()
    syntaxNode = parameter
    self.typeInstead = typeInstead
    self.caseInstead = caseInstead
    self.text = false
    self.unique = unique
    self.hold = hold
    self.release = false
    self.copy = false
    self.held = false
    self.inlined = false
    self.sanitizedForIdentifier = false
    self.remainderOfScope = false
    self.parenthesizeComplex = false
    self.parenthesizeBraces = false
  }

  static func construct(
    _ parameter: ParsedImplementationParameter,
    typeInstead: ParsedTypeReference? = nil,
    caseInstead: ParsedTypeReference? = nil
  ) -> Result<NativeActionImplementationParameter, ErrorList<NativeActionImplementationParameter.ConstructionError>> {
    var errors: [NativeActionImplementationParameter.ConstructionError] = []

    let name: UnicodeText
    let syntaxNode: ParsedUninterruptedIdentifier
    var text = false
    var unique = false
    var hold = false
    var release = false
    var copy = false
    var held = false
    var inlined = false
    var sanitizedForIdentifier = false
    var remainderOfScope = false
    var parenthesizeComplex = false
    var parenthesizeBraces = false
    switch parameter {
    case .simple(let simple):
      name = simple.identifierText()
      syntaxNode = simple
    case .modified(let modified):
      name = modified.parameter.identifierText()
      syntaxNode = modified.parameter
      switch modified.identifierText() {
      case "text of ()":
        text = true
      case "unique ()":
        unique = true
      case "hold on ()":
        hold = true
      case "release of ()":
        release = true
      case "copy of ()":
        copy = true
      case "held ()":
        held = true
      case "() inlined":
        inlined = true
      case "(), parenthesizing complex":
        parenthesizeComplex = true
      case "() inlined, parenthesizing braces":
        inlined = true
        parenthesizeBraces = true
      case "(), parenthesizing braces":
        parenthesizeBraces = true
      case "() sanitized for identifier":
        sanitizedForIdentifier = true
      case "remainder of ()":
        remainderOfScope = true
      default:
        errors.append(.unknownModifier(modified))
      }
    }

    if !errors.isEmpty {
      return .failure(ErrorList(errors))
    }
    return .success(
      NativeActionImplementationParameter(
        name: name,
        syntaxNode: syntaxNode,
        typeInstead: typeInstead,
        caseInstead: caseInstead,
        text: text,
        unique: unique,
        hold: hold,
        release: release,
        copy: copy,
        held: held,
        inlined: inlined,
        sanitizedForIdentifier: sanitizedForIdentifier,
        remainderOfScope: remainderOfScope,
        parenthesizeComplex: parenthesizeComplex,
        parenthesizeBraces: parenthesizeBraces
      )
    )
  }
}

extension NativeActionImplementationParameter {
  func specializing(
    typeLookup: [UnicodeText: ParsedTypeReference]
  ) -> NativeActionImplementationParameter {
    return NativeActionImplementationParameter(
      name: name,
      syntaxNode: syntaxNode,
      typeInstead: typeLookup[name] ?? typeInstead?.specializing(typeLookup: typeLookup),
      caseInstead: typeLookup[name] ?? caseInstead?.specializing(typeLookup: typeLookup),
      text: text,
      unique: unique,
      hold: hold,
      release: release,
      copy: copy,
      held: held,
      inlined: inlined,
      sanitizedForIdentifier: sanitizedForIdentifier,
      remainderOfScope: remainderOfScope,
      parenthesizeComplex: parenthesizeComplex,
      parenthesizeBraces: parenthesizeBraces
    )
  }
}
