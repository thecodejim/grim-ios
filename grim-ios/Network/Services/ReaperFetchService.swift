
import Foundation

class ReaperFetchService: ReaperService {
    @discardableResult
    func fetchData<Resource: ReaperDataResource>(for resource: Resource, completion: @escaping (Result<Resource.Model, NetworkError>) -> Void) -> DataTask? {
        guard let urlRequest = resource.urlRequest() else {
            completion(.failure(.couldNotCreateURLRequest))
            
            return nil
        }
      
        let dataTask = session.perform(request: urlRequest) { data, URLResponse, error in
            let result = NetworkResponseHandler.ResultFrom(resource: resource, response: URLResponse, data: data, error: error)
            
            completion(result)
        }
        
        return dataTask
    }
}
