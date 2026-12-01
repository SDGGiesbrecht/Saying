public struct OpeningBracketSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension OpeningBracketSyntax {
  public static var scalar: Unicode.Scalar {
    return "[" as Unicode.Scalar
  }
}
