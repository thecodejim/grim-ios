///
/// Resource for Reaper endpoint: http://host:port/_/1008
///
/// Causes Reaper to pause playing / recording.
///
import Foundation

struct ReaperPauseResource: ReaperResource {
    var host: String
    let path = "1008"
}
