public struct OpeningExclamationMarkSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension OpeningExclamationMarkSyntax {
  public static var scalar: Unicode.Scalar {
    return "¡" as Unicode.Scalar
  }
}
