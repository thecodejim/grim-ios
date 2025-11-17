//
//  ReaperDataResourceService.swift
//  grim-ios-proto
//
//  Created by admin@longbeardsoftware.com on 7/31/19.
//  Copyright © 2019 Long Beard Software. All rights reserved.
//

import Foundation

class ReaperFetchService: ReaperService {
    @discardableResult
    func fetchData<Resource: ReaperDataResource>(for resource: Resource, completion: @escaping (Result<Resource.Model, NetworkError>) -> Void) -> DataTask? {
        guard let urlRequest = resource.urlRequest() else {
            completion(.failure(.couldNotCreateURLRequest))
            return nil
        }
      
        let dataTask = session.perform(request: urlRequest) { (data, response, error) in
            let result = NetworkResponseHandler.resultFrom(resource: resource, response: response, data: data, error: error)
            completion(result)
        }
        
        return dataTask
    }
}
