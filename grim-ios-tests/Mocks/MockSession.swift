
import Foundation

class MockSession: Session {
    var urlFromRequest: URL?
    
    func perform(request: URLRequest, completion: @escaping DataTaskResult) -> DataTask {
        urlFromRequest = request.url
        
        let dataTask = MockDataTask()
        return dataTask
    }

    func invalidateAndCancel() {}
    func cancelAllRequests() {}
}
