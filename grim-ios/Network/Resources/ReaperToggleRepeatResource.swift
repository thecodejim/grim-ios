///
/// Resource for Reaper endpoint: http://host:port/_/1068
///
/// Causes Reaper to toggle repeat.
///
import Foundation

struct ReaperToggleRepeatResource: ReaperResource {
    var host: String
    let path = "1068"
}
