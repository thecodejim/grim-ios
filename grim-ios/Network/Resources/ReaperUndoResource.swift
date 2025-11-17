///
/// Resource for Reaper endpoint: http://host:port/_/40029
///
/// Causes Reaper to undo.
///
import Foundation

struct ReaperUndoResource: ReaperResource {
    var host: String
    let path = "40029"
}
