///
/// Model for Reaper endpoint: http://host:port/_/GET/command_id
///
/// When a User adds a `GrimAction` that has command state we
/// include in the `ReaperUpdate` a GET call for each unique command ID.
///
/// **Reaper Docs**
///
/// `CMDSTATE \t command_id \t state`
///
/// `state>0 for on, 0=off, -1=no state`
///
import Foundation

struct ReaperCommandState: ReaperModel {
    enum CommandState: String {
        case noState = "-1"
        case off = "0"
        case on = "1"
    }
    
    enum ReaperCommandStateError: Error {
        case parsingFailed
    }
    
    let commandID: String
    let commandState: CommandState
    
    func serialize() -> String {
        let tag = ReaperCommandState.Tag
        let delimiter = ReaperCommandState.Delimiter
        
        let commandIDString = commandID
        let commandStateString = commandState.rawValue
        
        return
            tag + delimiter + commandIDString + delimiter +
            commandStateString
    }
    
    func pretty() -> String {
        let newLine = ReaperCommandState.NewLine
        let pad = ReaperCommandState.PadChar
        
        let commandIDHeading = "ID".padding(toLength: 8, withPad: pad, startingAt: 0)
        let commandStateHeading = "State".padding(toLength: 6, withPad: pad, startingAt: 0)
        
        var headingString = String(format:"%@ %@", commandIDHeading, commandStateHeading)
        
        headingString += newLine
        
        let commandIDString = commandID.padding(toLength: 8, withPad: pad, startingAt: 0)
        let commandStateString = commandState.rawValue.padding(toLength: 6, withPad: pad, startingAt: 0)
        
        let bodyString = String(format:"%@ %@", commandIDString, commandStateString)
        
        return headingString + bodyString + newLine
    }
}

extension ReaperCommandState {
    init(from line: String) throws {
        let delimiter = ReaperCommandState.Delimiter
        let expectedTokenCount = ReaperCommandState.TokenCount
        let parsingFailedError = ReaperCommandStateError.parsingFailed
        
        let commandStateTokens = line.components(separatedBy: delimiter);
        
        guard commandStateTokens.count == expectedTokenCount else {
            throw parsingFailedError
        }
        
        let newCommandID = commandStateTokens[1]
        let newCommandState = commandStateTokens[2]
        
        commandID = newCommandID
        commandState = CommandState(rawValue: newCommandState)!
    }
}

fileprivate extension ReaperCommandState {
    private static let Tag = "CMDSTATE"
    private static let Delimiter = "\t"
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let TokenCount = 3
}
