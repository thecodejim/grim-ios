
import Foundation
import os.log

struct NetworkResponseHandler {
    static func ResultFrom(resource: ReaperResource, response: URLResponse?, error: Error?) -> Result<Void, NetworkError> {
        guard let response = response as? HTTPURLResponse else {
            if let error = error {
                return .failure(.sessionError(error: error))
            } else {
                return .failure(.noHTTPURLResponse)
            }
        }

        switch response.statusCode {
        case 200..<400:
            return .success(())
        default:
            return .failure(.statusCodeError(statusCode: response.statusCode))
        }
    }
    
    static func ResultFrom<Resource: ReaperDataResource>(resource: Resource, response: URLResponse?, data: Data?, error: Error?) -> Result<Resource.Model, NetworkError> {
        guard let response = response as? HTTPURLResponse else {
            if let error = error {
                return .failure(.sessionError(error: error))
            } else {
                return .failure(.noHTTPURLResponse)
            }
        }

        guard let data = data else {
            if let networkError = NetworkServiceError(from: response, with: error) {
                return .failure(networkError)
            } else {
                return .failure(NetworkError.noDataReturned)
            }
        }

        switch response.statusCode {
        case 200..<400:
            let modelTypeName = resource.modelTypeName
            
            let parseResult = Result<Resource.Model, Error> {
                os_signpost(.begin, log: .parse, name: ParseModel, signpostID: ParseID, "%s", modelTypeName)
                let model = try resource.model(from: data)
                os_signpost(.end, log: .parse, name: ParseModel, signpostID: ParseID, "%s", modelTypeName)
                
                return model
            }
            
            switch parseResult {
            case .success(let model):
                return .success(model)
            case .failure(let error):
                os_signpost(.end, log: .parse, name: ParseModel, signpostID: ParseID, "%s", error.debugDescription)
                
                return .failure(.parsingModel(error: error))
            }
        default:
            return .failure(.statusCodeError(statusCode: response.statusCode))
        }
    }

    private static let ParseID = OSSignpostID(log: .parse)
    private static let ParseModel = StaticString("parseModel")
    
    private static func NetworkServiceError(from response: HTTPURLResponse, with error: Error?) -> NetworkError? {
        switch response.statusCode {
        case 400..<600:
            return .statusCodeError(statusCode: response.statusCode)
        default:
            if let error = error {
                return .sessionError(error: error)
            }
            
            return nil
        }
    }
}
