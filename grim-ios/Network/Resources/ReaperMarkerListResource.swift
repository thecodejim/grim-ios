///
/// Resource for Reaper endpoint: http://host:port/_/MARKER
///
/// - SeeAlso: `ReaperMarkerList`
///
import Foundation

struct ReaperMarkerListResource: ReaperMultiLineResource {
    typealias Model = ReaperMarkerList

    var host: String
    let path = "MARKER"

    func model(from lines: [String]) throws -> Model {
        return try ReaperMarkerList(from: lines)
    }
}
