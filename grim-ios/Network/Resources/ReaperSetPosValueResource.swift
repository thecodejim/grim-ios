///
/// Resource for Reaper endpoint: http://host:port/_/SET/POS/value_in_seconds
///
/// Causes Reaper to set play head at given position.
///
/// **Reaper Docs**
///
/// `Sets edit cursor position (seeking playback) to value_in_seconds`
///
import Foundation

struct ReaperSetPosValueResource: ReaperSetValueResource {
    var host: String
    let path = "POS"
    var valueString: String
}
