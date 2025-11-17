///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/RECMON/value
///
/// Causes Reaper to cycle record monitor mode for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx, sets record monitoring for track.`
/// `if value is <0, record monitoring is cycled, otherwise 1=on, 2=auto.`
/// `Does not need SET/UNDO.`
///
import Foundation

struct ReaperToggleTrackRecordMonitorResource: ReaperSetTrackValueResource {
    var host: String
    let path = "RECMON"
    var trackIndex: String
    var valueString = "-1"
}
