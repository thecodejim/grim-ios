///
/// Resource for Reaper endpoint: http://host:port/_/GET/command_id
///
/// Gets boolean command state for a given Action with `commandID`
///
/// - SeeAlso: `ReaperCommandState`
///
import Foundation

struct ReaperCommandStateResource: ReaperSingleLineResource {
    typealias Model = ReaperCommandState
    
    var host: String
    let path = ""
    var commandID: String
    
    func model(from line: [String]) throws -> Model {
        return try ReaperCommandState(from: line[0])
    }
}

extension ReaperCommandStateResource {
    func urlRequest() -> URLRequest? {
        let urlString = "http://\(host)/_/GET/\(commandID)"
        
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        return request
    }
}
