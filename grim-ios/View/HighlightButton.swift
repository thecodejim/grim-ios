
import UIKit

class HighlightButton: UIButton {
    var originalTintColor: UIColor?
    var originalTitleColor: UIColor?
    var originalBackgroundImage: UIImage?
    var originalImage: UIImage?
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        originalTintColor = tintColor
        originalTitleColor = titleColor(for: .normal)
        originalBackgroundImage = backgroundImage(for: .normal)
        originalImage = image(for: .normal)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        tintColor = .lightGray
        
        let titleColorHighlighted = titleColor(for: .highlighted)
        setTitleColor(titleColorHighlighted, for: .normal)
        
        let highlightedBackgroundImage = backgroundImage(for: .highlighted)
        setBackgroundImage(highlightedBackgroundImage, for: .normal)
        
        let highlightedImage = image(for: .highlighted)
        setImage(highlightedImage, for: .normal)
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        
        let delay = HighlightButton.TouchesEndedDelay
        
        runOnMain(after: delay) {
            self.tintColor = self.originalTintColor
            self.setTitleColor(self.originalTitleColor, for: .normal)
            self.setBackgroundImage(self.originalBackgroundImage, for: .normal)
            self.setImage(self.originalImage, for: .normal)
        }
    }
}

fileprivate extension HighlightButton {
    private static let TouchesEndedDelay: TimeInterval = 0.2
}
