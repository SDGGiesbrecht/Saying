public struct LeftChevronQuotationMarkSyntax {

  public init() {
  }

  public var children: [SyntaxNode] {
    return [] as [SyntaxNode]
  }
}

extension LeftChevronQuotationMarkSyntax {
  public static var scalar: Unicode.Scalar {
    return "«" as Unicode.Scalar
  }
}
