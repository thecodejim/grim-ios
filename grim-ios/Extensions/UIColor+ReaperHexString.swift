/// Turns Reaper Color into `UIColor`
///
/// Reaper Color is in the form of `0xaarrggbb` nonzero if a custom color set.
///
/// Alpha is always 1 and only a single digit, despite what Reaper's docs say.
///
/// **Example**
///
/// `reaperHex = (String) "14B0082"`
/// `hexNumber = (UInt64) 21692546`
///
/// `r = (CGFloat) 0.29411764705882354`
/// `g = (CGFloat) 0 `
/// `b = (CGFloat) 0.50980392156862742 `
///
import UIKit

extension UIColor {
    private static let ReaperHexColorCharacterCount = 7
    private static let ReaperAlpha: CGFloat = 1.0
    
    public convenience init?(reaperHex: String) {
        let r, g, b: CGFloat

        if reaperHex.count == UIColor.ReaperHexColorCharacterCount {
            let scanner = Scanner(string: reaperHex)
            
            var hexNumber: UInt64 = 0

            if scanner.scanHexInt64(&hexNumber) {
                r = CGFloat((hexNumber & 0x0ff0000) >> 16)  / 255
                g = CGFloat((hexNumber & 0x000ff00) >> 8)   / 255
                b = CGFloat(hexNumber & 0x00000ff)          / 255

                self.init(red: r, green: g, blue: b, alpha: UIColor.ReaperAlpha)
                
                return
            }
        }

        return nil
    }
}
