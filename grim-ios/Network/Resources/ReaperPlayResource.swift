///
/// Resource for Reaper endpoint: http://host:port/_/1007
///
/// Causes Reaper to play.
///
import Foundation

struct ReaperPlayResource: ReaperResource {
    var host: String
    let path = "1007"
}
