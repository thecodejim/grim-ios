
import Foundation

enum NetworkState {
    case initial
    case hasWiFi
    case hasHost
    case connected
    case demo
    
    func errorForState() -> NetworkError? {
        switch self {
        case .initial:
            return NetworkError.noWiFi
        case .hasWiFi:
            return NetworkError.noHost
        case .hasHost:
            return NetworkError.noReaper
        case .connected, .demo:
            return nil
        }
    }
}
