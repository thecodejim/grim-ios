///
/// Resource for Reaper endpoint: http://host:port/_/TRANSPORT
///
/// - SeeAlso: `ReaperTransport`
///
import Foundation

struct ReaperTransportResource: ReaperSingleLineResource {
    typealias Model = ReaperTransport

    var host: String
    let path = "TRANSPORT"

    func model(from line: [String]) throws -> Model {
        return try ReaperTransport(from: line[0])
    }
}
