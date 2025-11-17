///
/// Composite Resource for Reaper endpoint:
/// http://host:port/_/TRANSPORT;BEATPOS;NTRACK;TRACK;GET/command_id;...
///
/// We append GET/command_id for every unique command id user has added
/// a `GrimAction` for and that Action also has state.
///
/// This gets called every ~100ms.
///
/// - SeeAlso: `ReaperUpdate`
///
import Foundation

struct ReaperUpdateResource: ReaperMultiLineResource {
    typealias Model = ReaperUpdate

    var host: String
    var commandIDs: [String] = []
    
    var path: String {
        get {
            return commandIDs.reduce("TRANSPORT;BEATPOS;NTRACK;TRACK") { path, commandID in
                return path + ";GET/\(commandID)"
            }
        }
    }

    func model(from lines: [String]) throws -> Model {
        return try ReaperUpdate(from: lines)
    }
}
