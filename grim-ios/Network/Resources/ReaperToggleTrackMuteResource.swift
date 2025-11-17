///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/MUTE/value
///
/// Causes Reaper to toggle mute for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx, sets mute for track.`
/// `if value is <0, mute is toggled. Does not need SET/UNDO.`
///
import Foundation

struct ReaperToggleTrackMuteResource: ReaperSetTrackValueResource {
    var host: String
    let path = "MUTE"
    var trackIndex: String
    var valueString = "-1"
}
