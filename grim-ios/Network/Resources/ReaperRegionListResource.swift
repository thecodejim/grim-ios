///
/// Resource for Reaper endpoint: http://host:port/_/REGION
///
/// - SeeAlso: `ReaperRegionList`
///
import Foundation

struct ReaperRegionListResource: ReaperMultiLineResource {
    typealias Model = ReaperRegionList

    var host: String
    let path = "REGION"

    func model(from lines: [String]) throws -> Model {
        return try ReaperRegionList(from: lines)
    }
}
