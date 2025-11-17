
import Foundation

class ReaperSendService: ReaperService {
    @discardableResult
    func sendCommand(for resource: ReaperResource, completion: @escaping (Result<Void, NetworkError>) -> Void) -> DataTask? {
        guard let urlRequest = resource.urlRequest() else {
            completion(.failure(.couldNotCreateURLRequest))
            
            return nil
        }
      
        let dataTask = session.perform(request: urlRequest) { data, response, error in
            let result = NetworkResponseHandler.ResultFrom(resource: resource, response: response, error: error)
            
            completion(result)
        }
        
        return dataTask
    }
}
