///
/// A `ReaperSingleLineResource` can parse a `String`
/// that is a single line into a `ReaperModel`
///
/// All Reaper responses are UTF8 encoded Strings.
///
/// Implements `model(from string: String)` to get
/// the single line from the returned data.
///
import Foundation

enum LineParsingError: Error {
    case emptyString
}

protocol ReaperSingleLineResource: ReaperStringResource {
    func model(from line: [String]) throws -> Model
}

extension ReaperSingleLineResource {
    func model(from string: String) throws -> Model {
        let line = try lineParse(from: string)
        
        return try model(from: [line])
    }
    
    private func lineParse(from string: String) throws -> String {
        guard string.count > 0 else {
            throw LineParsingError.emptyString
        }
        
        let lines = string.components(separatedBy: "\n")
        
        return lines[0]
    }
}
