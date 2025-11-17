///
/// Model for Reaper endpoint: http://host:port/_/MARKER;REGION
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperMarkerList` for more info.
/// - SeeAlso: `ReaperRegionList` for more info.
/// - SeeAlso: `UIColor+ReaperHexString`
///
/// **Reaper Docs**
///
/// `MARKER_LIST`
/// `MARKER \t name \t ID \t position [\t color]`
/// `MARKER_LIST_END`
///
/// `REGION_LIST`
/// `REGION \t name \t ID \t start-position \t end-position [\t color]`
/// `REGION_LIST_END`
///
import Foundation

struct ReaperMarkersRegions: ReaperModel {
    enum ReaperMarkersRegionsError: Error {
        case parsingFailed
    }
    
    let markerList: ReaperMarkerList
    let regionList: ReaperRegionList
    
    func serialize() -> String {
        return markerList.serialize() + ReaperMarkersRegions.NewLine + regionList.serialize()
    }
    
    func pretty() -> String {
        return markerList.pretty() + "\n" + regionList.pretty()
    }
}

extension ReaperMarkersRegions {
    init(from lines: [String]) throws {
        guard lines.count >= ReaperMarkersRegions.MinimumLineCount else {
            throw ReaperMarkersRegionsError.parsingFailed
        }
        
        let markerListEndIndex = lines.firstIndex(of: ReaperMarkersRegions.End)!
        let regionListStartIndex = markerListEndIndex + 1
        
        let markerLines = Array(lines[0...markerListEndIndex])
        let regionLines = Array(lines[regionListStartIndex..<lines.count])
        
        markerList = try ReaperMarkerList(from: markerLines)
        regionList = try ReaperRegionList(from: regionLines)
    }
}

extension ReaperMarkersRegions {
    static func InitModel() -> ReaperMarkersRegions {
        let newLine = ReaperMarkersRegions.NewLine
        
        let reaperMarkerListInit = ReaperMarkerList.InitModel().serialize()
        let reaperRegionListInit = ReaperRegionList.InitModel().serialize()
        
        let lines = (reaperMarkerListInit + newLine + reaperRegionListInit).components(separatedBy: newLine)
        
        return try! ReaperMarkersRegions(from: lines)
    }
}

fileprivate extension ReaperMarkersRegions {
    private static let End = "MARKER_LIST_END"
    private static let NewLine = "\n"
    
    private static let MinimumLineCount = 4
}
