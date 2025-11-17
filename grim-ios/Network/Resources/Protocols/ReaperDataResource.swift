///
/// A `ReaperDataResource` returns some data from Reaper.
///
/// An associated `ReaperModel` handles parsing.
///
/// All Reaper responses are UTF8 encoded Strings.
///
/// `modelTypeName` will return a `String` that simply states
///  the Model name. Useful for logging parse errors and benchmarking.
///
import Foundation

protocol ReaperDataResource: ReaperResource {
    associatedtype Model: ReaperModel
    
    func model(from data: Data) throws -> Model
}

extension ReaperDataResource {
    var modelTypeName: String {
        return String(describing: Model.self)
    }
}
