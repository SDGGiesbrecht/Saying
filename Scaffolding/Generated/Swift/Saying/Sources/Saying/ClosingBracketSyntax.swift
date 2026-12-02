public struct ClosingBracketSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension ClosingBracketSyntax {
  public static var scalar: Unicode.Scalar {
    return "]" as Unicode.Scalar
  }
}
