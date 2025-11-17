
import Foundation

extension NSObject {
    func runOnMain(_ code: @escaping () -> ()) {
        DispatchQueue.main.async {
            code()
        }
    }
    
    func runOnMain(after delay: TimeInterval, _ code: @escaping () -> ()) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            code()
        }
    }
}
