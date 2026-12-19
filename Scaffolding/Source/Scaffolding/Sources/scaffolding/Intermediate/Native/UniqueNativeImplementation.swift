import Saying

struct UniqueNativeImplementation: Hashable {
  let implementation: UnicodeText
  let location: UnicodeText
}

extension UniqueNativeImplementation {
  init(native: NativeThingImplementationIntermediate, declaration: ParsedThingDeclarationProtocol) {
    self.implementation = native.textComponents.joined(separator: "◌")
    self.location = declaration.location.stableStartLocation()
  }
  init?(native: NativeActionImplementationIntermediate, declaration: ParsedActionDeclarationPrototype) {
    let implementation = native.expression.textComponents.joined(separator: "◌")
    if implementation.isEmpty || implementation == "◌" {
      return nil
    }
    self.implementation = implementation
    self.location = declaration.location.stableStartLocation()
  }
}

extension UniqueNativeImplementation {

  func insert(
    with annotation: Set<UnicodeText>,
    into annotatedSet: inout [UniqueNativeImplementation: [UnicodeText]]
  ) {
    let sorted = annotation.sorted(by: { $0.lexicographicallyPrecedes($1) })
    insert(with: sorted, into: &annotatedSet)
  }
  private func insert(
      with annotation: [UnicodeText],
      into annotatedSet: inout [UniqueNativeImplementation: [UnicodeText]]
    ) {
    if let existing = annotatedSet[self] {
      if annotation.lexicographicallyPrecedes(existing, by: { $0.lexicographicallyPrecedes($1) }) {
        annotatedSet[self] = annotation
      }
    } else {
      annotatedSet[self] = annotation
    }
  }

  static func union(_ a: [UniqueNativeImplementation: [UnicodeText]], _ b: [UniqueNativeImplementation: [UnicodeText]]) -> [UniqueNativeImplementation: [UnicodeText]] {
    var result = a
    for (key, value) in b {
      key.insert(with: value, into: &result)
    }
    return result
  }
}
