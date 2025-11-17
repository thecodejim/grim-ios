
import Foundation
import os.log

class TabBarViewModel {
    enum AppState {
        case background
        case foreground
    }
    
    enum TabBarViewState {
        case backgroundAndDisconnected
        case backgroundAndConnected
        case foregroundAndDisconnected
        case foregroundAndConnected
        case demo
    }
    
    enum TabBarCurrentView {
        case transport
        case mixer
        case markersregions
        case actions
    }
    
    enum NotificationViewState {
        case disconnected
        case connected
        case demo
    }
    
    var networkController: ReaperNetwork
    var coreDataController: CoreDataController
    
    let transportViewModel: TransportViewModel
    let mixerViewModel: MixerViewModel
    let markersRegionsViewModel: MarkersRegionsViewModel
    let actionsViewModel: ActionsViewModel
    
    var currentView = Dynamic(TabBarCurrentView.transport)
    var notificationViewState = Dynamic(NotificationViewState.disconnected)
    var notificationViewText = Dynamic("")
    var isShowingConnectionView = Dynamic(false)
    
    var connectionViewModel: ConnectionViewModel?
    
    func appMovedToForeground() {
        appState = .foreground
    }
    
    func appMovedToBackground() {
        appState = .background
    }
    
    func tapNotificationView() {
        showConnectionView()
    }
    
    func tapTransportButton() {
        currentView.value = .transport
    }
    
    func tapMixerButton() {
        currentView.value = .mixer
    }
    
    func tapMarkersRegionsButton() {
        currentView.value = .markersregions
    }
    
    func tapActionsButton() {
        currentView.value = .actions
    }
    
    init(network: ReaperNetwork, coreData: CoreDataController, transport: TransportViewModel, mixer: MixerViewModel, markerRegion: MarkersRegionsViewModel, actions: ActionsViewModel) {
        os_log("%s init", log: .viewCycle, type: .info, TabBarViewModel.Tag)
        
        self.networkController = network
        self.coreDataController = coreData
        
        self.transportViewModel = transport
        self.mixerViewModel = mixer
        self.markersRegionsViewModel = markerRegion
        self.actionsViewModel = actions
        
        networkController.addNetworkStateObserverAndFire(self)  { [weak self] networkState in
            guard let strongSelf = self else {
                return
            }
            
            strongSelf.setViewState(for: networkState, for: strongSelf.appState)
        }
    }
    
    deinit {
        os_log("%s deinit", log: .viewCycle, type: .info, TabBarViewModel.Tag)
        
        invalidateTimers()
    }
    
    private var appState: AppState = .background {
        didSet {
            os_log("%s app state changed", log: .blogic, type: .info, TabBarViewModel.Tag)
            
            setViewState(for: networkController.networkState, for: appState)
        }
    }
    
    private func setViewState(for networkState: NetworkState, for appState: AppState) {
        if networkState == .demo {
            viewState = .demo
        } else if appState == .background {
            if networkState == .connected {
                viewState = .backgroundAndConnected
            } else {
                viewState = .backgroundAndDisconnected
            }
        } else {
            if networkState == .connected {
                viewState = .foregroundAndConnected
            } else {
                viewState = .foregroundAndDisconnected
            }
        }
    }
    
    private var viewState: TabBarViewState = .backgroundAndDisconnected {
        didSet {
            switch viewState {
            case .backgroundAndDisconnected:
                os_log("%s viewState = backgroundAndDisconnected", log: .blogic, type: .info, TabBarViewModel.Tag)
                
                stopTimerForFetchUpdates()
                stopTimerForFetchMarkersRegions()
                
                notificationViewState.value = .disconnected
                notificationViewText.value = "Not Connected To Reaper\nTap Here to Connect"
                
                setAllViewsToInit()
            case .backgroundAndConnected:
                os_log("%s viewState = backgroundAndConnected", log: .blogic, type: .info, TabBarViewModel.Tag)
                
                stopTimerForFetchUpdates()
                stopTimerForFetchMarkersRegions()
                
                notificationViewState.value = .connected
                notificationViewText.value = "Connected To Reaper"
            case .foregroundAndDisconnected:
                os_log("%s viewState = foregroundAndDisconnected", log: .blogic, type: .info, TabBarViewModel.Tag)
                
                stopTimerForFetchUpdates()
                stopTimerForFetchMarkersRegions()
                
                notificationViewState.value = .disconnected
                notificationViewText.value = "Not Connected To Reaper\nTap Here to Connect"
                
                setAllViewsToInit()
            case .foregroundAndConnected:
                os_log("%s viewState = foregroundAndConnected", log: .blogic, type: .info, TabBarViewModel.Tag)
                
                startTimerToFetchUpdates()
                startTimerToFetchMarkersRegions()
                
                notificationViewState.value = .connected
                notificationViewText.value = "Connected To Reaper"
            case .demo:
                os_log("%s viewState = demo", log: .blogic, type: .info, TabBarViewModel.Tag)
                
                startTimerToFetchUpdates()
                startTimerToFetchMarkersRegions()
                
                notificationViewState.value = .demo
                notificationViewText.value = "Demo Mode\nTap Here to Change"
            }
        }
    }
    
    private func setAllViewsToInit() {
        let reaperTransportInit = ReaperTransport.InitModel()
        let reaperBeatPosInit = ReaperBeatPos.InitModel()
        let transportModelInit = (reaperTransportInit, reaperBeatPosInit)
        let reaperTrackListInit = ReaperTrackList.InitModel()
        let reaperMarkersRegionsInit = ReaperMarkersRegions.InitModel()
        
        transportViewModel.model = transportModelInit
        mixerViewModel.model = reaperTrackListInit
        markersRegionsViewModel.model = reaperMarkersRegionsInit
    }
    
    private weak var fetchUpdateTimer: Timer?
    private weak var fetchMarkersRegionsTimer: Timer?
    
    private func startTimerToFetchUpdates() {
        os_log("%s startTimerToFetchUpdates", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        DispatchQueue.main.async {
            self.fetchUpdateTimer?.invalidate()
            
            self.fetchUpdateTimer = Timer.scheduledTimer(withTimeInterval: TabBarViewModel.FetchUpdateTimerIntervalSeconds, repeats: true) { [weak self] timer in
                self?.onFetchUpdateTimer()
            }
        }
    }

    private func stopTimerForFetchUpdates() {
        os_log("%s stopTimerForFetchUpdates", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        DispatchQueue.main.async {
            self.fetchUpdateTimer?.invalidate()
        }
    }
    
    private func onFetchUpdateTimer() {
        let commandIDs = actionsViewModel.model.reaperCommandIDsForStatefulActions
        
        networkController.fetchReaperUpdate(with: commandIDs) { [weak self] result in
            guard let strongSelf = self else {
                return
            }
            
            switch result {
            case .success(let updateModel):
                let transportModel = (updateModel.transport, updateModel.beatPos)
                
                strongSelf.transportViewModel.model = transportModel
                strongSelf.mixerViewModel.model = updateModel.trackList
                strongSelf.actionsViewModel.reaperCommandStates = updateModel.commandStates
            case .failure(let networkError):
                strongSelf.handleNetworkError(networkError)
            }
        }
    }
    
    private func startTimerToFetchMarkersRegions() {
        os_log("%s startTimerToFetchMarkersRegions", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        DispatchQueue.main.async {
            self.fetchMarkersRegionsTimer?.invalidate()
            
            self.fetchMarkersRegionsTimer = Timer.scheduledTimer(withTimeInterval: TabBarViewModel.FetchMarkersRegionsTimerIntervalSeconds, repeats: true) { [weak self] timer in
                self?.onFetchMarkersRegionsTimer()
            }
        }
    }

    private func stopTimerForFetchMarkersRegions() {
        os_log("%s stopTimerForFetchMarkersRegions", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        DispatchQueue.main.async {
            self.fetchMarkersRegionsTimer?.invalidate()
        }
    }
    
    private func onFetchMarkersRegionsTimer() {
        networkController.fetchReaperMarkersRegions() { [weak self] result in
            guard let strongSelf = self else {
                return
            }
            
            switch result {
            case .success(let markersRegionsModel):
                strongSelf.markersRegionsViewModel.model = markersRegionsModel
            case .failure(let networkError):
                strongSelf.handleNetworkError(networkError)
            }
        }
    }
    
    private func invalidateTimers() {
        fetchUpdateTimer?.invalidate()
        fetchMarkersRegionsTimer?.invalidate()
    }
    
    private func showConnectionView() {
        let connectionViewModel = ConnectionViewModel(network: networkController)
        
        connectionViewModel.onPressCloseButton = { [unowned self] in
            self.dismissConnectionView()
        }
        
        connectionViewModel.onPressDemoModeButton = { [unowned self] in
            self.enableDemoMode()
            
            self.dismissConnectionViewAfterDelay()
        }
        
        connectionViewModel.onPressCancelDemoModeButton = { [unowned self] in
            guard self.networkController.demoMode == true else {
                return
            }
            
            self.deleteAllActionsCreatedInDemoMode()
            
            self.disableDemoMode()
            
            self.dismissConnectionViewAfterDelay()
        }
        
        self.connectionViewModel = connectionViewModel
        
        isShowingConnectionView.value = true
    }
    
    private func dismissConnectionViewAfterDelay() {
        let dismissDelayTime = TabBarViewModel.DismissConnectionViewDelayTimeSeconds
        
        DispatchQueue.main.asyncAfter(deadline: .now() + dismissDelayTime) {
            self.dismissConnectionView()
        }
    }
    
    private func dismissConnectionView() {
        isShowingConnectionView.value = false
    }
    
    private func enableDemoMode() {
        os_log("%s enableDemoMode", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        networkController.demoMode = true
    }
    
    private func disableDemoMode() {
        os_log("%s disableDemoMode", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        networkController.demoMode = false
    }
    
    private func deleteAllActionsCreatedInDemoMode() {
        os_log("%s deleteAllActionsCreatedInDemoMode", log: .blogic, type: .info, TabBarViewModel.Tag)
        
        let grimActionsCreatedInDemoMode = coreDataController.fetchGrimActionsCreatedInDemoMode()
        
        for grimAction in grimActionsCreatedInDemoMode {
            do {
                try coreDataController.delete(grimAction: grimAction)
            } catch {
                self.handleDeleteActionError(error as! CoreDataError)
            }
        }
        
        let grimActionList = coreDataController.fetchGrimActionList()
        actionsViewModel.model = grimActionList
    }
    
    private func handleNetworkError(_ error: NetworkError) {
        os_log("%s error: could not fetch data due to network error", log: .blogic, type: .error, TabBarViewModel.Tag)
    }
    
    private func handleDeleteActionError(_ error: CoreDataError) {
        os_log("%s error: could not delete action due to core data error", log: .blogic, type: .error, TabBarViewModel.Tag)
    }
}

fileprivate extension TabBarViewModel {
    private static let Tag = "TabBarViewModel"
    
    private static let DismissConnectionViewDelayTimeSeconds = 0.5
    
    private static let FetchUpdateTimerIntervalSeconds = 0.1
    private static let FetchMarkersRegionsTimerIntervalSeconds = 1.0
}
