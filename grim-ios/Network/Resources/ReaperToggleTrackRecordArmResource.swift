///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/RECARM/value
///
/// Causes Reaper to toggle record armed for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx, sets record arm enabled for track.`
/// `if value is <0, record arm enabled is toggled. Does not need SET/UNDO.`
///
import Foundation

struct ReaperToggleTrackRecordArmResource: ReaperSetTrackValueResource {
    var host: String
    let path = "RECARM"
    var trackIndex: String
    var valueString = "-1"
}
