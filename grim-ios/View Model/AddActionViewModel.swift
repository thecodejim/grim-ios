
import Foundation
import os.log

class AddActionViewModel {
    enum ViewState {
        case noTextEditing
        case nameTextEditing
        case commandIDTextEditing
    }
    
    enum AddActionError: Error {
        case noName
        case noCommandID
        case couldNotAdd(error: Error)
    }
    
    var networkController: ReaperNetwork
    var coreDataController: CoreDataController
    
    var model: GrimAction? {
        didSet {
            onDidSetModel()
        }
    }
    
    typealias VoidClosure = ()->()
    typealias ResultInClosure = (Result<GrimActionList?, AddActionError>)->()
    
    var onPressCloseButton: VoidClosure?
    var onDismissWithResult: ResultInClosure?
    
    var isShowingNoConnectionLabel = Dynamic(false)
    
    var textEditingState = Dynamic(ViewState.nameTextEditing)
    
    var nameTextFieldText = Dynamic("")
    var commandIDTextFieldText = Dynamic("")
    
    func pressCloseButton() {
        textEditingState.value = .noTextEditing
        
        if let onPressCloseButton = onPressCloseButton {
            onPressCloseButton()
        }
    }
    
    func pressSaveButton() {
        textEditingState.value = .noTextEditing
        
        guard nameTextFieldText.value.count > 0 else {
            if let onDismissWithResult = onDismissWithResult {
                onDismissWithResult(.failure(AddActionError.noName))
            }
            
            return
        }
        
        guard commandIDTextFieldText.value.count > 0 else {
            if let onDismissWithResult = onDismissWithResult {
                onDismissWithResult(.failure(AddActionError.noCommandID))
            }
            
            return
        }
        
        let name = nameTextFieldText.value
        let commandID = commandIDTextFieldText.value
        
        let isNewAction = model == nil
        
        if isNewAction {
            let newIdentifier = UUID()
            let isInDemoMode = self.isInDemoMode
            let grimAction = GrimAction(identifier: newIdentifier, name: name, description: "", reaperCommandID: commandID, hasCommandState: false, createdInDemoMode: isInDemoMode)
            fetchCommandStateAndSave(with: grimAction)
        } else {
            let needsNewFetch = commandID != model!.reaperCommandID
            
            if needsNewFetch {
                let grimAction = GrimAction(identifier: model!.identifier, name: name, description: "", reaperCommandID: commandID, hasCommandState: false, createdInDemoMode: model!.createdInDemoMode)
                fetchCommandStateAndSave(with: grimAction)
            } else {
                let grimAction = GrimAction(identifier: model!.identifier, name: name, description: "", reaperCommandID: commandID, hasCommandState: model!.hasCommandState, createdInDemoMode: model!.createdInDemoMode)
                do {
                    try coreDataController.save(grimAction: grimAction)
                    
                    fetchNewActionListAndDismiss()
                } catch {
                    let coreDataError = error as! CoreDataError
                    
                    handleCoreDataError(coreDataError)
                }
            }
        }
    }
    
    init(network: ReaperNetwork, coreData: CoreDataController, model: GrimAction?) {
        self.networkController = network
        self.coreDataController = coreData
        self.model = model
        
        onDidSetModel()
        
        networkController.addNetworkStateObserverAndFire(self)  { [weak self] state in
            guard let strongSelf = self else {
                return
            }
            
            if (state != .connected && state != .demo) {
                strongSelf.isShowingNoConnectionLabel.value = true
            } else {
                strongSelf.isShowingNoConnectionLabel.value = false
            }
        }
    }
    
    private var isInDemoMode: Bool {
        return networkController.demoMode
    }
    
    private func onDidSetModel() {
        if let model = model {
            nameTextFieldText.value = model.name
            commandIDTextFieldText.value = model.reaperCommandID
        }
    }
    
    private func fetchCommandStateAndSave(with action: GrimAction) {
        networkController.fetchReaperCommandState(with: action.reaperCommandID) { [weak self] result in
            guard let strongSelf = self else {
                return
            }
            
            switch result {
            case .success(let commandState):
                let hasCommandState = commandState.commandState != .noState
                let grimAction = GrimAction(identifier: action.identifier, name: action.name, description: action.description, reaperCommandID: action.reaperCommandID, hasCommandState: hasCommandState, createdInDemoMode: action.createdInDemoMode)
                
                do {
                    try strongSelf.coreDataController.save(grimAction: grimAction)
                    
                    strongSelf.fetchNewActionListAndDismiss()
                } catch {
                    let coreDataError = error as! CoreDataError
                    
                    strongSelf.handleCoreDataError(coreDataError)
                }
            case .failure(let networkError):
                strongSelf.handleNetworkError(networkError)
            }
        }
    }
    
    private func fetchNewActionListAndDismiss() {
        let grimActionList = coreDataController.fetchGrimActionList()
        
        if let onDismissWithResult = onDismissWithResult {
            onDismissWithResult(.success(grimActionList))
        }
    }
    
    private func handleNetworkError(_ error: NetworkError) {
        os_log("%s error: could fetch commandID due to network error", log: .blogic, type: .error, AddActionViewModel.Tag)
        
        let networkError = error
        
        if let onDismissWithResult = onDismissWithResult {
            onDismissWithResult(.failure(AddActionError.couldNotAdd(error: networkError)))
        }
    }
    
    private func handleCoreDataError(_ error: CoreDataError) {
        os_log("%s error: could not save action due to core data error", log: .blogic, type: .error, AddActionViewModel.Tag)
        
        let coreDataError = error
        
        if let onDismissWithResult = onDismissWithResult {
            onDismissWithResult(.failure(AddActionError.couldNotAdd(error: coreDataError)))
        }
    }
}

fileprivate extension AddActionViewModel {
    private static let Tag = "AddActionViewModel"
}
