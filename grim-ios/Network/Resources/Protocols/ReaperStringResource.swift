///
/// A `ReaperStringResource` can parse a `String` into a `ReaperModel`
///
/// All Reaper responses are UTF8 encoded Strings.
///
/// Implements `model(from data: Data)` to convert `Data`
/// into a `String`
///
import Foundation

enum StringParsingError: Error {
    case emptyData
    case invalidStringData
}

protocol ReaperStringResource: ReaperDataResource {
    func model(from string: String) throws -> Model
}

extension ReaperStringResource {
    func model(from data: Data) throws -> Model {
        let string = try stringParse(from: data)
        
        return try model(from: string)
    }
    
    private func stringParse(from data: Data) throws -> String {
        guard data.count > 0 else {
            throw StringParsingError.emptyData
        }
        
        guard let string = String(data: data, encoding: .utf8) else {
            throw StringParsingError.invalidStringData
        }
        
        return string
    }
}
