
import Foundation

protocol Session {
    typealias DataTaskResult = (Data?, URLResponse?, Error?) -> Void
    
    func perform(request: URLRequest, completion: @escaping DataTaskResult) -> DataTask
    func cancelAllRequests()
    func invalidateAndCancel()
}
