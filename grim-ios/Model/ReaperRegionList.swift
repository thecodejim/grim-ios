///
/// Model for Reaper endpoint: http://host:port/_/REGION
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperRegion` for more info.
/// - SeeAlso: `ReaperMarkersRegions`
/// - SeeAlso: `UIColor+ReaperHexString`
///
/// **Reaper Docs**
///
/// `REGION_LIST`
/// `REGION \t name \t ID \t start-position \t end-position [\t color]`
/// `REGION_LIST_END`
///
import Foundation

struct ReaperRegionList: ReaperModel {
    enum ReaperRegionListError: Error {
        case parsingFailed
    }
    
    let regions: [ReaperRegion]
    
    func serialize() -> String {
        let tag = ReaperRegionList.Tag
        let end = ReaperRegionList.End
        let newLine = ReaperRegionList.NewLine
        
        let startString = tag + newLine
        
        let reaperRegionListString = regions.reduce(startString) { reaperRegionList, region in
            reaperRegionList + region.serialize() + newLine
        }
        
        return reaperRegionListString + end
    }
    
    func pretty() -> String {
        let newLine = ReaperRegionList.NewLine
        let pad = ReaperRegionList.PadChar
        
        let idHeading = "ID".padding(toLength: 4, withPad: pad, startingAt: 0)
        let nameHeading = "Name".padding(toLength: 15, withPad: pad, startingAt: 0)
        let startPositionHeading = "Start".padding(toLength: 20, withPad: pad, startingAt: 0)
        let endPositionHeading = "End".padding(toLength: 20, withPad: pad, startingAt: 0)
        let colorHeading = "Color".padding(toLength: 10, withPad: pad, startingAt: 0)
        
        let startString = String(format:"%@ %@ %@ %@ %@ %@", idHeading, nameHeading, startPositionHeading, endPositionHeading, colorHeading, newLine)
        
        let reaperRegionListPrettyString = regions.reduce(startString) { reaperRegionList, region in
            return reaperRegionList + region.pretty() + newLine
        }
        
        return reaperRegionListPrettyString
    }
}

extension ReaperRegionList {
    init(from lines: [String]) throws {
        guard lines.count >= ReaperRegionList.MinimumLineCount else {
            throw ReaperRegionListError.parsingFailed
        }
        
        let lastIndex = lines.count - 1
        
        let newRegionsArray = lines.enumerated().filter { index, line in
            index != 0 && index != lastIndex
        }.compactMap { _, line in
            try? ReaperRegion(from: line)
        }
        
        regions = newRegionsArray
    }
}

extension ReaperRegionList {
    static func InitModel() -> ReaperRegionList {
        let tag = ReaperRegionList.Tag
        let end = ReaperRegionList.End
        
        return try! ReaperRegionList(from: [tag, ReaperRegion.InitModel().serialize(), end])
    }
}

fileprivate extension ReaperRegionList {
    private static let Tag = "REGION_LIST"
    private static let End = "REGION_LIST_END"
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let MinimumLineCount = 2
}
