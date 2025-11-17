///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/WIDTH/value
///
/// Causes Reaper to set width/pan2 to given value for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx, sets width for a track via control surface API.`
/// `If value starts with + or -, adjustment is relative.`
/// `Range is always -1..1. If value ends in "g", then ganging is ignored.`
/// `Does not need SET/UNDO.`
///
import Foundation

struct ReaperSetTrackWidthResource: ReaperSetTrackValueResource {
    var host: String
    let path = "WIDTH"
    var trackIndex: String
    var valueString: String
}
