
import UIKit

class MeterView: UIView {
    var isHorizontal = false
    
    var meterTintColor: UIColor = .green {
        didSet {
            meterLayer.strokeColor = meterTintColor.cgColor
        }
    }
    
    var level: CGFloat = 0.0 {
        didSet {
            meterLayer.removeAllAnimations()
            
            var start: CGPoint
            var end: CGPoint
            
            if isHorizontal {
                let width = bounds.width * level
                start = CGPoint(x: bounds.origin.x, y: bounds.origin.y)
                end = CGPoint(x: width, y: bounds.origin.y)
            } else {
                let height = bounds.height * level
                start = CGPoint(x: 0, y: bounds.height)
                end = CGPoint(x: 0, y: bounds.height - height)
            }
            
            let oldLinePath = meterLayer.path
            
            let newLinePath = UIBezierPath()
            newLinePath.move(to: start)
            newLinePath.addLine(to: end)
            
            let animation = CABasicAnimation(keyPath: "path")
            animation.fromValue = oldLinePath
            animation.toValue = newLinePath
            animation.duration = MeterView.AnimationDuration
            
            meterLayer.add(animation, forKey: "line")
            
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            meterLayer.path = newLinePath.cgPath
            meterLayer.strokeEnd = 1
            CATransaction.commit()
        }
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        meterLayer = CAShapeLayer()
        meterLayer.frame = bounds
        meterLayer.lineWidth = bounds.width * UIScreen.main.scale
        meterLayer.fillColor = nil
        meterLayer.strokeColor = meterTintColor.cgColor
        meterLayer.strokeEnd = 0
        
        layer.addSublayer(meterLayer)
    }
    
    private var meterLayer: CAShapeLayer = CAShapeLayer()
}

fileprivate extension MeterView {
    private static let AnimationDuration: CFTimeInterval = 0.1
}
