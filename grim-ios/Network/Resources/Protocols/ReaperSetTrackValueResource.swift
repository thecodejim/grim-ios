///
/// A `ReaperSetTrackValueResource` can send a
/// value to a Reaper track at given `trackIndex`
///
import Foundation

protocol ReaperSetTrackValueResource: ReaperSetValueResource {
    var trackIndex: String { get set }
}

extension ReaperSetTrackValueResource {
    func urlRequest() -> URLRequest? {
        let urlString = "http://\(host)/_/SET/TRACK/\(trackIndex)/\(path)/\(valueString)"
        
        guard let url = URL(string: urlString) else {
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        return request
    }
}
