
import Foundation

class ReaperService {
    let session: Session
    
    init(session: Session = DefaultSession()) {
        self.session = session
    }

    deinit {
        session.invalidateAndCancel()
    }
    
    private class func DefaultSession() -> URLSession {
        let defaultSessionConfig = URLSessionConfiguration.ephemeral
        defaultSessionConfig.allowsCellularAccess = false
        defaultSessionConfig.networkServiceType = .responsiveData
        defaultSessionConfig.requestCachePolicy = .reloadIgnoringLocalCacheData
        defaultSessionConfig.timeoutIntervalForRequest = 1
        defaultSessionConfig.timeoutIntervalForResource = 1
        defaultSessionConfig.waitsForConnectivity = false
        
        let defaultSession = URLSession(configuration: defaultSessionConfig)
        
        return defaultSession
    }
}
