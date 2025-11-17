///
/// A `ReaperSetValueResource` can send a
/// value to Reaper.
///
import Foundation

protocol ReaperSetValueResource: ReaperResource {
    var valueString: String { get set }
}

extension ReaperSetValueResource {
    func urlRequest() -> URLRequest? {
        let urlString = "http://\(host)/_/SET/\(path)/" + valueString
        
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        return request
    }
}
