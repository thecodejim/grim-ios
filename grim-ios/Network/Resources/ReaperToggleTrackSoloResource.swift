///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/SOLO/value
///
/// Causes Reaper to cycle record monitor mode for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx, sets solo for track.`
/// `if value is <0, solo is toggled.`
/// `Does not need SET/UNDO.`
///
import Foundation

struct ReaperToggleTrackSoloResource: ReaperSetTrackValueResource {
    var host: String
    let path = "SOLO"
    var trackIndex: String
    var valueString = "-1"
}
