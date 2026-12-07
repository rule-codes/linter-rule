public import Lint

extension Lint.Rule.Outcome {

    /// One side of an outcome: how many findings, and whether the rule applied.
    public struct Tally: Sendable, Equatable {
        public let count: Swift::Int
        public let applicability: Lint.Rule.Observation.Applicability
    }
}

extension Lint.Rule.Outcome.Tally: CustomStringConvertible {

    public var description: Swift::String {
        "\(count) (\(applicability))"
    }
}
