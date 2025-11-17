///
/// Resource for Reaper endpoint: http://host:port/_/40030
///
/// Causes Reaper to redo.
///
import Foundation

struct ReaperRedoResource: ReaperResource {
    var host: String
    let path = "40030"
}
