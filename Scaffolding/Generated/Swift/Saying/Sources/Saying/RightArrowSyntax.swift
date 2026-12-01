public struct RightArrowSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension RightArrowSyntax {
  public static var scalar: Unicode.Scalar {
    return "→" as Unicode.Scalar
  }
}
