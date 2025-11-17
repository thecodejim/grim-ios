///
/// Resource for Reaper endpoint: http://host:port/_/1013
///
/// Causes Reaper to record.
///
import Foundation

struct ReaperRecordResource: ReaperResource {
    var host: String
    let path = "1013"
}
