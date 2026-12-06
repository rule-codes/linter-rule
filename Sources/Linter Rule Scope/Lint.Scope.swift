public import Lint
public import SwiftSyntax

extension Lint {

    public enum Scope {}
}

extension Lint.Scope {

    public static func record(
        at node: some SyntaxProtocol,
        in source: borrowing Lint.Source.Parsed,
        severity: Diagnostic.Severity,
        identifier: Swift::String,
        message: Swift::String
    ) -> Diagnostic.Record {
        let location = source.converter.location(for: node.positionAfterSkippingLeadingTrivia)
        return Diagnostic.Record(
            location: Source.Location(
                fileID: source.file.name.id,
                filePath: source.file.name.path,
                line: Text.Line.Number(UInt(location.line)),
                column: Text.Line.Column(_unchecked: Cardinal(UInt(location.column)))
            ),
            severity: severity,
            identifier: identifier,
            message: message
        )
    }
}
