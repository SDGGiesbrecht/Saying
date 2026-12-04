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
    if implementation.isEmpty {
      return nil
    }
    self.implementation = implementation
    self.location = declaration.location.stableStartLocation()
  }
}
