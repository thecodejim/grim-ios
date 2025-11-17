///
/// Resource for Reaper endpoint: http://host:port/_/40527
///
/// Causes Reaper to clear all track peaks
///
import Foundation

struct ReaperClearPeaksResource: ReaperResource {
    var host: String
    let path = "40527"
}
