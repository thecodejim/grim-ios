///
/// Causes Reaper to set time selection based on `startPos` and `endPos`
/// Will also enable repeat and set play head to `startPos`
///
/// This takes advantage of the ability to chain commands.
/// Reaper will serially execute every command separated by `;`
///
import Foundation

struct ReaperRegionLoopResource: ReaperResource {
    var host: String
    var startPos: Double
    var endPos: Double
    
    var path: String {
        return "40020;SET/POS/\(startPos);40222;SET/POS/\(endPos);40223;SET/POS/\(startPos);SET/REPEAT/1"
    }
}
