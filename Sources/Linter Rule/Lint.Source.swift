internal import Byte
public import Lint
internal import SwiftParser
internal import SwiftSyntax

extension Lint.Source {

    public static func parsed(
        from source: Swift::String,
        // swift-linter:disable:next raw concept
        // REASON: the name the parsed source is registered and reported under, written with / on every platform and often not on disk (`test.swift`); looked at Path and File.Path, which Win32 spells with \ and which add a parse that can fail.
        file: Swift::String = "test.swift",
        path: Lint.Source.Path? = nil,
        types: Swift::Set<Swift::String> = [],
        index: Lint.Source.Index? = nil
    ) -> Lint.Source.Parsed {
        let tree = Parser.parse(source: source)
        let converter = SourceLocationConverter(fileName: file, tree: tree)
        var manager = Source.Manager()
        let id = manager.register(
            fileID: file,
            filePath: file,
            content: [Byte](utf8: source)
        )
        return Self.Parsed(
            file: manager.file(for: id),
            path: path ?? Self.Path(file),
            tree: tree,
            converter: converter,
            types: types,
            index: index ?? .collect(from: tree)
        )
    }
}
