public import Lint
internal import SwiftParser

extension Lint.Rule {

    /// The rule observed on each of its own controls.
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
