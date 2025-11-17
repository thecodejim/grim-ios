///
/// Model for Reaper endpoint: http://host:port/_/MARKER
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// If no `ReaperMarker` exists for time 0:00.00 we insert one as a
/// convienience to the User to go to the beginning of a song.
///
/// - SeeAlso: `ReaperMarker` for more info.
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

struct ReaperMarkerList: ReaperModel {
    enum ReaperMarkerListError: Error {
        case parsingFailed
    }
    
    let markers: [ReaperMarker]
    
    func serialize() -> String {
        let tag = ReaperMarkerList.Tag
        let end = ReaperMarkerList.End
        let newLine = ReaperMarkerList.NewLine
        
        let startString = tag + newLine
        
        let reaperMarkerListString = markers.reduce(startString) { reaperMarkerList, marker -> String in
            reaperMarkerList + marker.serialize() + newLine
        }
        
        return reaperMarkerListString + end
    }
    
    func pretty() -> String {
        let newLine = ReaperMarkerList.NewLine
        let pad = ReaperMarkerList.PadChar
        
        let idHeading = "ID".padding(toLength: 4, withPad: pad, startingAt: 0)
        let nameHeading = "Name".padding(toLength: 15, withPad: pad, startingAt: 0)
        let positionHeading = "Position".padding(toLength: 20, withPad: pad, startingAt: 0)
        let colorHeading = "Color".padding(toLength: 10, withPad: pad, startingAt: 0)
        
        let startString = String(format:"%@ %@ %@ %@ %@", idHeading, nameHeading, positionHeading, colorHeading, newLine)
        
        let reaperMarkerListPrettyString = markers.reduce(startString) { reaperMarkerList, marker in
            return reaperMarkerList + marker.pretty() + newLine
        }
        
        return reaperMarkerListPrettyString
    }
}

extension ReaperMarkerList {
    init(from lines: [String]) throws {
        guard lines.count >= ReaperMarkerList.MinimumLineCount else {
            throw ReaperMarkerListError.parsingFailed
        }
        
        guard lines.count > ReaperMarkerList.MinimumLineCount else {
            markers = [ReaperMarkerList.CreateStartMarker()]
            
            return
        }
        
        let lastIndex = lines.count - 1
        
        let newMarkersArray = lines.enumerated().reduce([]) { markersArray, lineTuple in
            let index = lineTuple.0
            let line = lineTuple.1
            
            if index != 0 && index != lastIndex {
                if let marker = try? ReaperMarker(from: line) {
                    // if none exists, insert a marker at 0:00.00 as an easy way to go to start of song
                    if index == 1 && marker.startPosition >= ReaperMarkerList.MinimumStartPosition {
                        let startMarker = ReaperMarkerList.CreateStartMarker()
                        
                        return markersArray + [startMarker, marker]
                    } else {
                        return markersArray + [marker]
                    }
                }
            }
            
            return markersArray
        }
        
        markers = newMarkersArray as! [ReaperMarker]
    }
}

extension ReaperMarkerList {
    static func InitModel() -> ReaperMarkerList {
        let tag = ReaperMarkerList.Tag
        let end = ReaperMarkerList.End
        
        return try! ReaperMarkerList(from: [tag, ReaperMarker.InitModel().serialize(), end])
    }
}

fileprivate extension ReaperMarkerList {
    private static let Tag = "MARKER_LIST"
    private static let End = "MARKER_LIST_END"
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let MinimumLineCount = 2
    
    private static let MinimumStartPosition = 0.0005
    
    // returns a Marker to represent the beginning of a song
    private static func CreateStartMarker() -> ReaperMarker {
        let name = "Start"
        let id = 0
        let startPosition = 0.0
        let color = 0
        
        return ReaperMarker(name: name, id: id, startPosition: startPosition, color: color)
    }
}
