public struct ColonCharacterSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension ColonCharacterSyntax {
  public static var scalar: Unicode.Scalar {
    return ":" as Unicode.Scalar
  }
}
