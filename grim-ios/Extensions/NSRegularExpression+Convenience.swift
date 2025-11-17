
import Foundation

extension NSRegularExpression {
    func matches(_ string: String) -> Bool {
        let range = NSRange(location: 0, length: string.utf16.count)
        
        return firstMatch(in: string, options: [], range: range) != nil
    }
    
    convenience init(_ pattern: String) {
        do {
            try self.init(pattern: pattern)
        } catch {
            preconditionFailure("illegal regular expression: \(pattern)")
        }
    }
}
