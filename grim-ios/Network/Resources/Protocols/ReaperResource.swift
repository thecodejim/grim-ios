///
/// Defines a `ReaperResource`
///
/// All Resources have a `host`, entered by user in the form `http://ip_address:port`
/// The port is set in Reaper Options.
///
/// A `path` must also be specified which can be one or more Reaper commands separated by `;`
///
/// All web calls to Reaper are `GET` calls.
///
/// **Reaper Docs**
///
/// `host:port/_/command;command;command;command;...`
///
/// `There can be any reasonable number of commands, separated by semicolons.`
/// `They will be executed in order, and responses may be given, depending on the commands and the server.`
///
/// `The format of the response is a list of lines (separated by \n), and each line has tokens separated by \t.`
///
import Foundation

public protocol ReaperResource {
    var host: String { get set }
    var path: String { get }
    
    func urlRequest() -> URLRequest?
}

public extension ReaperResource {
    func urlRequest() -> URLRequest? {
        let urlString = "http://\(host)/_/\(path)"
        
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        return request
    }
}
