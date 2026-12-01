public struct ClosingExclamationMarkSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension ClosingExclamationMarkSyntax {
  public static var scalar: Unicode.Scalar {
    return "!" as Unicode.Scalar
  }
}
