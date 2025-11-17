///
/// Model for Reaper endpoint: http://host:port/_/REGION
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperRegionList` for more info.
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

struct ReaperRegion: ReaperModel {
    enum ReaperRegionError: Error {
        case parsingFailed
    }
    
    var name: String
    var id: Int
    var startPosition: Double
    var endPosition: Double
    var color: Int
    
    func serialize() -> String {
        let tag = ReaperRegion.Tag
        let delimiter = ReaperRegion.Delimiter
        
        let nameString = name
        let idString = String(id)
        let startPositionString = String(startPosition)
        let endPositionString = String(endPosition)
        let colorString = String(color)
        
        return
            tag + delimiter + nameString + delimiter +
            idString + delimiter + startPositionString + delimiter +
            endPositionString + delimiter + colorString
    }
    
    func pretty() -> String {
        let pad = ReaperRegion.PadChar
        
        let idString = String(id).padding(toLength: 4, withPad: pad, startingAt: 0)
        let nameToUse = name.isEmpty ? "(none)" : name
        let nameString = nameToUse.padding(toLength: 15, withPad: pad, startingAt: 0)
        let startPositionString = String(startPosition).padding(toLength: 20, withPad: pad, startingAt: 0)
        let endPositionString = String(endPosition).padding(toLength: 20, withPad: pad, startingAt: 0)
        let colorToUse = (color == 0) ? "(none)" : String(format:"%02X", color)
        let colorString = colorToUse.padding(toLength: 10, withPad: pad, startingAt: 0)
        
        return String(format:"%@ %@ %@ %@ %@", idString, nameString, startPositionString, endPositionString, colorString)
    }
}

extension ReaperRegion {
    init(from line: String) throws {
        let delimiter = ReaperRegion.Delimiter
        let expectedTokenCount = ReaperRegion.TokenCount
        let parsingFailedError = ReaperRegionError.parsingFailed
        
        let regionTokens = line.components(separatedBy: delimiter);
        
        guard regionTokens.count == expectedTokenCount else {
            throw parsingFailedError
        }
        
        let newName = regionTokens[1]
        
        guard let newID = Int(regionTokens[2]) else {
            throw parsingFailedError
        }
        
        guard let newStartPosition = Double(regionTokens[3]) else {
            throw parsingFailedError
        }
        
        guard let newEndPosition = Double(regionTokens[4]) else {
            throw parsingFailedError
        }
        
        guard let newColor = Int(regionTokens[5]) else {
            throw parsingFailedError
        }
        
        name = newName
        id = newID
        startPosition = newStartPosition
        endPosition = newEndPosition
        color = newColor
    }
}

extension ReaperRegion {
    static func InitModel() -> ReaperRegion {
        let tag = ReaperRegion.Tag
        let delimiter = ReaperRegion.Delimiter
        
        let initNameString = "Start"
        let initIDString = "1"
        let initStartPositionString = "0.0"
        let initEndPositionString = "0.0"
        let initColorString = "0"

        let initString =
            tag + delimiter + initNameString + delimiter +
            initIDString + delimiter + initStartPositionString + delimiter +
            initEndPositionString + delimiter + initColorString

        return try! ReaperRegion(from: initString)
    }
}

fileprivate extension ReaperRegion {
    private static let Tag = "REGION"
    private static let Delimiter = "\t"
    private static let PadChar = " "
    
    private static let TokenCount = 6
}
