///
/// Resource for Reaper endpoint: http://host:port/_/command_id
///
/// Causes Reaper to perform Action associated with `commandID`
///
/// - SeeAlso: Reaper Actions Menu
///
/// **Reaper Docs**
///
/// `numeric values 0-65535`
/// `REAPER command IDs. (todo: support for registered names, too). These typically do not have any response.`
///
/// `_123456789abcdef...`
/// `REAPER plug-in registered command IDs (also used by ReaScripts and custom actions)`
///
import Foundation

struct ReaperCommandResource: ReaperResource {
    var host: String
    let path = ""
    var commandID: String
}

extension ReaperCommandResource {
    func urlRequest() -> URLRequest? {
        let urlString = "http://\(host)/_/\(commandID)"
        
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        return request
    }
}
