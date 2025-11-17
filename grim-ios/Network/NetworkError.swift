
import Foundation

enum NetworkError: Error {
    case noWiFi
    case noHost
    case noReaper
    case couldNotCreateURLRequest
    case noHTTPURLResponse
    case sessionError(error: Error)
    case statusCodeError(statusCode: Int)
    case noDataReturned
    case parsingModel(error: Error)
}
