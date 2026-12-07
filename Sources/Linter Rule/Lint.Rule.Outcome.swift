public import Lint

extension Lint.Rule {

    /// What a rule found on one of its controls, beside what the control expects.
    public struct Outcome: Sendable, Equatable {
        public let control: Swift::String
        public let expected: Tally
        public let actual: Tally
    }
}

extension Lint.Rule.Outcome {

    /// Whether the rule found what the control expects.
    public var holds: Swift::Bool {
        expected == actual
    }
}

extension Lint.Rule.Outcome: CustomStringConvertible {

    public var description: Swift::String {
        "\(control): expected \(expected), got \(actual)"
    }
}
