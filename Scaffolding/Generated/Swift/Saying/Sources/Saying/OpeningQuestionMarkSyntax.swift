public struct OpeningQuestionMarkSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension OpeningQuestionMarkSyntax {
  public static var scalar: Unicode.Scalar {
    return "¿" as Unicode.Scalar
  }
}
