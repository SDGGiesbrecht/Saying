public struct RightToLeftQuestionMarkSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension RightToLeftQuestionMarkSyntax {
  public static var scalar: Unicode.Scalar {
    return "؟" as Unicode.Scalar
  }
}
