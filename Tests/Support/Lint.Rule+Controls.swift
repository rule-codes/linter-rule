public import Lint
internal import SwiftParser

extension Lint.Rule {

    public struct Outcome: Sendable, Equatable, CustomStringConvertible {
        public let control: Swift::String
        public let expected: Tally
        public let actual: Tally

        public var holds: Swift::Bool {
            expected == actual
        }

        public var description: Swift::String {
            "\(control): expected \(expected), got \(actual)"
        }

        @available(*, deprecated, renamed: "expected.applicability")
        public var expectedApplicability: Lint.Rule.Observation.Applicability { expected.applicability }

        @available(*, deprecated, renamed: "actual.applicability")
        public var actualApplicability: Lint.Rule.Observation.Applicability { actual.applicability }
    }

    public func outcomes() -> [Outcome] {
        controls.map { control in
            let parsed = Lint.Source.parsed(
                from: control.source,
                file: control.path.underlying,
                path: control.path,
                index: control.index(tree: Parser.parse(source: control.source)) { Parser.parse(source: $0) }
            )
            let observation = observe(parsed, .warning)
            return Outcome(
                control: control.id.underlying,
                expected: Outcome.Tally(count: control.expectation.count, applicability: control.applicability),
                actual: Outcome.Tally(count: observation.findings.count, applicability: observation.applicability)
            )
        }
    }
}

extension Lint.Rule.Outcome {

    /// One side of an outcome: how many findings, and whether the rule applied.
    public struct Tally: Sendable, Equatable, CustomStringConvertible {
        public let count: Swift::Int
        public let applicability: Lint.Rule.Observation.Applicability

        public var description: Swift::String {
            "\(count) (\(applicability))"
        }
    }
}
