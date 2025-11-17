
import UIKit

class ThumbTextSlider: UISlider {
    var thumbTextLabel: UILabel = UILabel()

    override func layoutSubviews() {
        super.layoutSubviews()

        thumbTextLabel.frame = thumbFrame
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        
        addSubview(thumbTextLabel)
        
        thumbTextLabel.textAlignment = .center
        thumbTextLabel.layer.zPosition = layer.zPosition + 1
    }
    
    private var thumbFrame: CGRect {
        return thumbRect(forBounds: bounds, trackRect: trackRect(forBounds: bounds), value: value)
    }
}
