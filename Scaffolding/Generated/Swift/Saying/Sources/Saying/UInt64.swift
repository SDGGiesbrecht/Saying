extension UInt64 {
  public static var arithmeticZero: UInt64 {
    return 0 as UInt64
  }
}

extension UInt64 {
  public static var one: UInt64 {
    return 1 as UInt64
  }
}

extension UInt64 {
  public mutating func incrementAccordingToDefaultUnlimitedIncrementation() {
    self += UInt64.one
  }
}

extension UInt64 {
  public mutating func increment() {
    self.incrementAccordingToDefaultUnlimitedIncrementation()
  }
}
