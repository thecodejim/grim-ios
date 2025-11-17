
import Foundation

class MarkersCellViewModel {
    var model: ReaperMarker {
        didSet {
            onDidSetModel()
        }
    }
    
    var idText = Dynamic("")
    var nameText = Dynamic("")
    var startPositionText = Dynamic("")
    var colorHexString = Dynamic("")
    
    func unbindAll() {
        idText.listener = nil
        nameText.listener = nil
        startPositionText.listener = nil
        colorHexString.listener = nil
    }
    
    init(model: ReaperMarker) {
        self.model = model
        
        onDidSetModel()
    }
    
    private func onDidSetModel() {
        idText.value = String(model.id)
        nameText.value = model.name.count > 0 ? model.name : "Marker \(model.id)"
        startPositionText.value = String(format: "%0.3f", model.startPosition)
        colorHexString.value = String(format:"%02X", model.color)
    }
}
