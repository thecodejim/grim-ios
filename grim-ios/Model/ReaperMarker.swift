///
/// Model for Reaper endpoint: http://host:port/_/MARKER
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperMarkerList` for more info.
/// - SeeAlso: `ReaperMarkersRegions`
/// - SeeAlso: `UIColor+ReaperHexString`
/// 
/// **Reaper Docs**
///
/// `MARKER_LIST`
/// `MARKER \t name \t ID \t position [\t color]`
/// `MARKER_LIST_END`
///
import Foundation

struct ReaperMarker: ReaperModel {
    enum ReaperMarkerError: Error {
        case parsingFailed
    }
    
    var name: String
    var id: Int
    var startPosition: Double
    var color: Int
    
    func serialize() -> String {
        let tag = ReaperMarker.Tag
        let delimiter = ReaperMarker.Delimiter
        
        let nameString = name
        let idString = String(id)
        let startPositionString = String(startPosition)
        let colorString = String(color)
        
        return
            tag + delimiter + nameString + delimiter +
            idString + delimiter + startPositionString + delimiter +
            colorString
    }
    
    func pretty() -> String {
        let pad = ReaperMarker.PadChar
        
        let idString = String(id).padding(toLength: 4, withPad: pad, startingAt: 0)
        let nameToUse = name.isEmpty ? "(none)" : name
        let nameString = nameToUse.padding(toLength: 15, withPad: pad, startingAt: 0)
        let positionString = String(startPosition).padding(toLength: 20, withPad: pad, startingAt: 0)
        let colorToUse = (color == 0) ? "(none)" : String(format:"%02X", color)
        let colorString = colorToUse.padding(toLength: 10, withPad: pad, startingAt: 0)
        
        return String(format:"%@ %@ %@ %@", idString, nameString, positionString, colorString)
    }
}

extension ReaperMarker {
    init(from line: String) throws {
        let delimiter = ReaperMarker.Delimiter
        let expectedTokenCount = ReaperMarker.TokenCount
        let parsingFailedError = ReaperMarkerError.parsingFailed
        
        let markerTokens = line.components(separatedBy: delimiter);
        
        guard markerTokens.count == expectedTokenCount else {
            throw parsingFailedError
        }
        
        let newName = markerTokens[1]
        
        guard let newID = Int(markerTokens[2]) else {
            throw parsingFailedError
        }
        
        guard let newStartPosition = Double(markerTokens[3]) else {
            throw parsingFailedError
        }
        
        guard let newColor = Int(markerTokens[4]) else {
            throw parsingFailedError
        }
        
        name = newName
        id = newID
        startPosition = newStartPosition
        color = newColor
    }
}

extension ReaperMarker {
    static func InitModel() -> ReaperMarker {
        let tag = ReaperMarker.Tag
        let delimiter = ReaperMarker.Delimiter
        
        let initNameString = "Start"
        let initIDString = "1"
        let initStartPositionString = "0.0"
        let initColorString = "0"

        let initString =
            tag + delimiter + initNameString + delimiter +
            initIDString + delimiter + initStartPositionString + delimiter +
            initColorString

        return try! ReaperMarker(from: initString)
    }
}

fileprivate extension ReaperMarker {
    private static let Tag = "MARKER"
    private static let Delimiter = "\t"
    private static let PadChar = " "
    
    private static let TokenCount = 5
}
