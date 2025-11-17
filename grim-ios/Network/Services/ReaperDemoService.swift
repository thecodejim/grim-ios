
import Foundation

class ReaperDemoService : ReaperService {
    let demoAudioPlayer = DemoAudioPlayer()
    
    @discardableResult
    func fetchData<Resource: ReaperDataResource>(for resource: Resource, completion: @escaping (Result<Resource.Model, NetworkError>) -> Void) -> DataTask? {
        guard let data = demoAudioPlayer.dataForResource(resource) else {
            completion(.failure(NetworkError.noDataReturned))
            
            return nil
        }
        
        var result: Result<Resource.Model, NetworkError>
        
        let parseResult = Result<Resource.Model, Error> {
            let model = try resource.model(from: data)
            return model
        }
        
        switch parseResult {
        case .success(let model):
            result = .success(model)
        case .failure(let error):
            result = .failure(.parsingModel(error: error))
        }
        
        completion(result)
        
        return nil
    }
    
    @discardableResult
    func sendCommand(for resource: ReaperResource, completion: @escaping (Result<Void, NetworkError>) -> Void) -> DataTask? {
        demoAudioPlayer.dataForResource(resource)
        
        let result: Result<Void, NetworkError> = .success(())
        
        completion(result)
        
        return nil
    }
}
