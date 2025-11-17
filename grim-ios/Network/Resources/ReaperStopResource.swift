///
/// Resource for Reaper endpoint: http://host:port/_/40667
///
/// Causes Reaper to stop.
///
import Foundation

struct ReaperStopResource: ReaperResource {
    var host: String
    let path = "40667"
}
