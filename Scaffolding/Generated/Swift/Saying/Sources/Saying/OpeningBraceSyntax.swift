public struct OpeningBraceSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension OpeningBraceSyntax {
  public static var scalar: Unicode.Scalar {
    return "{" as Unicode.Scalar
  }
}
