///
/// Composite Resource for Reaper endpoint: http://host:port/_/MARKER;REGION
///
/// - SeeAlso: `ReaperMarkersRegions`
///
import Foundation

struct ReaperMarkersRegionsResource: ReaperMultiLineResource {
    typealias Model = ReaperMarkersRegions

    var host: String
    let path = "MARKER;REGION"

    func model(from lines: [String]) throws -> Model {
        return try ReaperMarkersRegions(from: lines)
    }
}
