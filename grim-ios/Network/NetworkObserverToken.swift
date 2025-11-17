
import Foundation

class NetworkObserverToken {
    func cancel() {
        cancelClosure()
    }
    
    init(cancelClosure: @escaping () -> Void) {
        self.cancelClosure = cancelClosure
    }
    
    private let cancelClosure: () -> Void
}
