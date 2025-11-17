
import Foundation

class ActionButtonViewModel {
    var model: GrimAction {
        didSet {
            onDidSetModel()
        }
    }
    
    typealias StringInClosure = (String)->()
    typealias UUIDInClosure = (UUID)->()
    
    var onTapButton: StringInClosure?
    var onTapDeleteButton: UUIDInClosure?
    
    var actionNameText = Dynamic("")
    var isDeleteButtonHidden = Dynamic(true)
    var isButtonEnabled = Dynamic(false)
    
    func tapButton() {
        if let onTapButton = onTapButton {
            onTapButton(model.reaperCommandID)
        }
    }
    
    func tapDeleteButton() {
        if let onTapDeleteButton = onTapDeleteButton {
            onTapDeleteButton(model.identifier)
        }
    }
    
    init(model: GrimAction) {
        self.model = model
        
        onDidSetModel()
    }
    
    private func onDidSetModel() {
        actionNameText.value = model.name
    }
}
