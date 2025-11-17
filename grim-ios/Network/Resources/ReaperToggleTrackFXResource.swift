///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/FX/value
///
/// Causes Reaper to toggle FX enabled for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx, sets fx enabled for track.`
/// `if value is <0, fx enabled is toggled.`
/// `Does not need SET/UNDO.`
///
import Foundation

struct ReaperToggleTrackFXResource: ReaperSetTrackValueResource {
    var host: String
    let path = "FX"
    var trackIndex: String
    var valueString = "-1"
}
