
import Foundation
import CoreData
import os.log

class ActionsViewModel {
    var networkController: ReaperNetwork
    var coreDataController: CoreDataController
    
    var model: GrimActionList {
        didSet {
            onDidSetModel()
        }
    }
    
    var reaperCommandStates: [ReaperCommandState]? {
        didSet {
            onDidSetReaperCommandStates()
        }
    }
    
    var isEditingButtons = Dynamic(false)
    var shouldReloadButtons = Dynamic(false)
    var isShowingAddActionView = Dynamic(false)
    var scrollViewOffset: Dynamic<(Float,Float)> = Dynamic((0.0, 0.0))
    var isShowingNoActionsLabel = Dynamic(false)
    
    var addActionViewModel: AddActionViewModel?
    
    func pressEditButton() {
        shouldHideDeleteButtonInButtons = isEditingButtons.value
        updateButtonViewModels()
        isEditingButtons.value = !isEditingButtons.value
    }
    
    func pressAddButton() {
        isEditingButtons.value = false
        showAddAction(with: nil)
    }
    
    func viewModelForButton(at index: Int) -> ActionButtonViewModel {
        return buttonViewModels[index]
    }
    
    init(network: ReaperNetwork, coreData: CoreDataController, model: GrimActionList) {
        self.networkController = network
        self.coreDataController = coreData
        self.model = model
        
        networkController.addNetworkStateObserver(self)  { [weak self] state in
            guard let strongSelf = self else {
                return
            }
            
            strongSelf.resetAllButtonStates()
        }
        
        onDidSetModel()
    }
    
    private var buttonViewModels: [ActionButtonViewModel] = []
    private var shouldHideDeleteButtonInButtons = true
    private var commandIDToButtonViewModelIndicesMap: [String:[Int]] = [:]
    
    private func onDidSetModel() {
        buttonViewModels = []
        commandIDToButtonViewModelIndicesMap = [:]
        createButtonViewModels()
        createCommandIDToButtonViewModelIndexMap()
        
        shouldReloadButtons.value = true
        shouldReloadButtons.value = false
        
        isShowingNoActionsLabel.value = buttonViewModels.count == 0
    }
    
    private func onDidSetReaperCommandStates() {
        if let states = reaperCommandStates {
            for state in states {
                if let indices = commandIDToButtonViewModelIndicesMap[state.commandID] {
                    for index in indices {
                        if index < buttonViewModels.count {
                            buttonViewModels[index].isButtonEnabled.value = (state.commandState == .on)
                        } else {
                            break
                        }
                    }
                }
            }
        }
    }
    
    private func resetAllButtonStates() {
        for buttonViewModel in buttonViewModels {
            buttonViewModel.isButtonEnabled.value = false
        }
    }
    
    private func createButtonViewModels() {
        for action in model.actions {
            let buttonViewModel = ActionButtonViewModel(model: action)
            
            buttonViewModel.onTapButton = { [unowned self] commandID in
                if self.isEditingButtons.value == true {
                    if let grimAction = self.coreDataController.fetchGrimAction(with: action.identifier) {
                        self.showAddAction(with: grimAction)
                    }
                } else {
                    self.networkController.sendCommandToReaper(with: commandID)
                }
            }
                
            buttonViewModel.isDeleteButtonHidden.value = shouldHideDeleteButtonInButtons
            
            buttonViewModel.onTapDeleteButton = { [unowned self] actionUUID in
                if let grimAction = self.coreDataController.fetchGrimAction(with: actionUUID) {
                    do {
                        try self.coreDataController.delete(grimAction: grimAction)
                        
                        let grimActionList = self.coreDataController.fetchGrimActionList()
                        
                        self.model = grimActionList
                        
                        self.shouldReloadButtons.value = true
                        self.shouldReloadButtons.value = false
                    } catch {
                        self.handleDeleteActionError(error as! CoreDataError)
                    }
                }
            }
            
            buttonViewModels.append(buttonViewModel)
        }
    }
    
    private func updateButtonViewModels() {
        for buttonViewModel in buttonViewModels {
            buttonViewModel.isDeleteButtonHidden.value = shouldHideDeleteButtonInButtons
        }
    }
    
    private func createCommandIDToButtonViewModelIndexMap() {
        for (buttonViewModelIndex, buttonViewModel) in buttonViewModels.enumerated() {
            let commandID = buttonViewModel.model.reaperCommandID

            if var indices = commandIDToButtonViewModelIndicesMap[commandID] {
                var shouldAdd = true
                
                for index in indices {
                    if index == buttonViewModelIndex {
                        shouldAdd = false
                    }
                }
                
                if shouldAdd {
                    indices.append(buttonViewModelIndex)
                }
                
                commandIDToButtonViewModelIndicesMap[commandID] = indices
            } else {
                commandIDToButtonViewModelIndicesMap[commandID] = [buttonViewModelIndex]
            }
        }
    }
    
    private func showAddAction(with grimAction: GrimAction?) {
        let addActionViewModel = AddActionViewModel(network: networkController, coreData: coreDataController, model: grimAction)
        
        addActionViewModel.onPressCloseButton = { [unowned self] in
            self.dismissAddAction()
        }
        
        addActionViewModel.onDismissWithResult = { [unowned self] result in
            self.dismissAddAction(with: result)
        }
        
        self.addActionViewModel = addActionViewModel
        
        isShowingAddActionView.value = true
    }
    
    private func dismissAddAction(with result: Result<GrimActionList?, AddActionViewModel.AddActionError>) {
        switch result {
        case .success(let grimActionList):
            shouldHideDeleteButtonInButtons = true
            isEditingButtons.value = false
            
            if let model = grimActionList {
                self.model = model
                
                shouldReloadButtons.value = true
                shouldReloadButtons.value = false
            }
            
            addActionViewModel = nil
            isShowingAddActionView.value = false
        case .failure(let error):
            handleAddActionError(error)
            dismissAddAction()
        }
    }
    
    private func dismissAddAction() {
        shouldHideDeleteButtonInButtons = true
        updateButtonViewModels()
        isEditingButtons.value = false
        addActionViewModel = nil
        isShowingAddActionView.value = false
    }
    
    private func handleAddActionError(_ error: AddActionViewModel.AddActionError) {
        switch error {
        case .noName:
            os_log("%s error: user did not enter name", log: .blogic, type: .error, ActionsViewModel.Tag)
        case .noCommandID:
            os_log("%s error: user did not enter command id", log: .blogic, type: .error, ActionsViewModel.Tag)
        case .couldNotAdd(let error):
            if error is NetworkError {
                os_log("%s error: could not add action due to network error", log: .blogic, type: .error, ActionsViewModel.Tag)
            }
            
            if error is CoreDataError {
                os_log("%s error: could not add action due to core data error", log: .blogic, type: .error, ActionsViewModel.Tag)
            }
        }
    }
    
    private func handleDeleteActionError(_ error: CoreDataError) {
        os_log("%s error: could not delete action due to core data error", log: .blogic, type: .error, ActionsViewModel.Tag)
    }
}

fileprivate extension ActionsViewModel {
    private static let Tag = "ActionsViewModel"
}
