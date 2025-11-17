///
/// Model for Reaper endpoint: http://host:port/_/TRANSPORT;BEATPOS;NTRACK;TRACK;GET/command_id;...
///
/// This isn't a true Reaper model it's a compilation of several. We get this with `ReaperUpdateResource`
/// every ~100ms.
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperTransport`
/// - SeeAlso: `ReaperBeatPos`
/// - SeeAlso: `ReaperNumberOfTracks`
/// - SeeAlso: `ReaperTrackList`
/// - SeeAlso: `ReaperCommandState`
///
import Foundation

struct ReaperUpdate: ReaperModel {
    enum ReaperUpdateError: Error {
        case parsingFailed
    }
    
    let transport: ReaperTransport
    let beatPos: ReaperBeatPos
    let numberOfTracks: ReaperNumberOfTracks
    let trackList: ReaperTrackList
    let commandStates: [ReaperCommandState]
    
    func serialize() -> String {
        let newLine = ReaperUpdate.NewLine
        
        let serializedWithoutCommandStates = transport.serialize() + newLine + beatPos.serialize() + newLine + numberOfTracks.serialize() + newLine + trackList.serialize()
        
        return commandStates.reduce(serializedWithoutCommandStates) { serialized, commandState in
            return serialized + newLine + commandState.serialize()
        }
    }
    
    func pretty() -> String {
        let newLine = ReaperUpdate.NewLine
        
        let prettyWithoutCommandStates = transport.pretty() + newLine + beatPos.pretty() + newLine + numberOfTracks.pretty() + newLine + trackList.pretty()
        
        return commandStates.reduce(prettyWithoutCommandStates) { pretty, commandState in
            return pretty + newLine + commandState.pretty()
        }
    }
}

extension ReaperUpdate {
    init(from lines: [String]) throws {
        guard lines.count >= ReaperUpdate.MinimumLineCount else {
            throw ReaperUpdateError.parsingFailed
        }
        
        transport = try ReaperTransport(from: lines[0])
        beatPos = try ReaperBeatPos(from: lines[1])
        numberOfTracks = try ReaperNumberOfTracks(from: lines[2])
        
        let trackCount = numberOfTracks.trackCount
        
        let lastTrackIndex = 3 + trackCount
        
        let trackLines = Array(lines[3...lastTrackIndex])
        
        trackList = try ReaperTrackList(from: trackLines)
        
        let linesCountWithoutCommandStates = 4 + trackCount
        
        var states: [ReaperCommandState] = []
        
        if (lines.count > linesCountWithoutCommandStates) {
            for index in linesCountWithoutCommandStates..<lines.count {
                try states.append(ReaperCommandState(from: lines[index]))
            }
        }
        
        commandStates = states
    }
}

extension ReaperUpdate {
    static func InitModel() -> ReaperUpdate {
        let reaperTransportInitString = ReaperTransport.InitModel().serialize()
        let reaperBeatPosString = ReaperBeatPos.InitModel().serialize()
        let reaperNumberOfTracksString = ReaperNumberOfTracks.InitModel().serialize()
        let reaperTrackListString = ReaperTrackList.InitModel().serialize()
        
        let reaperUpdateLines = [reaperTransportInitString, reaperBeatPosString, reaperNumberOfTracksString, reaperTrackListString]
        
        return try! ReaperUpdate(from: reaperUpdateLines)
    }
}

fileprivate extension ReaperUpdate {
    private static let TrackTag = "TRACK"
    private static let NewLine = "\n"
    
    private static let MinimumLineCount = 4
}
