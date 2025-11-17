///
/// Resource for Reaper endpoint: http://host:port/_/SET/TRACK/index/VOL/value
///
/// Causes Reaper to set volume to given value for the track at index.
///
/// **Reaper Docs**
///
/// `Special case of SET/TRACK/index/xxxx,`
/// `sets volume for a track via control surface API (meaning it respects automation modes etc).`
/// `If value starts with + or -, then adjustment is relative (in dB),`
/// `otherwise adjustment is absolute (1=0dB, etc).`
/// `If value ends in "g", then ganging is ignored.`
/// `Does not need SET/UNDO.`
///
import Foundation

struct ReaperSetTrackVolumeResource: ReaperSetTrackValueResource {
    var host: String
    let path = "VOL"
    var trackIndex: String
    var valueString: String
}
