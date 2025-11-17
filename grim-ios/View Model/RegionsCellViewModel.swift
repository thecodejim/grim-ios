
import Foundation

class RegionsCellViewModel {
    var model: ReaperRegion {
        didSet {
            onDidSetModel()
        }
    }
    
    typealias StartAndEndPosInClosure = (Double, Double)->()
    
    var onTapRegionLoopButton: StartAndEndPosInClosure?
    
    var idText = Dynamic("")
    var nameText = Dynamic("")
    var startPositionText = Dynamic("")
    var endPositionText = Dynamic("")
    var colorHexString = Dynamic("")
    
    func onTapLoopButton() {
        if let onTapRegionLoopButton = onTapRegionLoopButton {
            onTapRegionLoopButton(model.startPosition, model.endPosition)
        }
    }
    
    func unbindAll() {
        idText.listener = nil
        nameText.listener = nil
        startPositionText.listener = nil
        endPositionText.listener = nil
        colorHexString.listener = nil
    }
    
    init(model: ReaperRegion) {
        self.model = model
        
        onDidSetModel()
    }
    
    private func onDidSetModel() {
        idText.value = String(model.id)
        nameText.value = model.name.count > 0 ? model.name : "Region \(model.id)"
        startPositionText.value = String(format: "%0.3f", model.startPosition)
        endPositionText.value = String(format: "%0.3f", model.endPosition)
        colorHexString.value = String(format:"%02X", model.color)
    }
}
