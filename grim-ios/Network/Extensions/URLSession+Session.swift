
import Foundation

extension URLSession: Session {
    func perform(request: URLRequest, completion: @escaping DataTaskResult) -> DataTask {
        let task = dataTask(with: request, completionHandler: completion)
        task.resume()
        
        return task
    }

    func cancelAllRequests() {
        getTasksWithCompletionHandler { dataTasks, uploadTasks, downloadTasks in
            URLSession.CancelTasks(dataTasks)
            URLSession.CancelTasks(uploadTasks)
            URLSession.CancelTasks(downloadTasks)
        }
    }

    private static func CancelTasks(_ tasks: [URLSessionTask]) {
        tasks.forEach { $0.cancel() }
    }
}
