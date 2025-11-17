
import Foundation
import Network
import os.log

class NetworkController: ReaperNetwork {
    var demoMode = false {
        didSet {
            if demoMode {
                os_log("%s demoMode enabled", log: .network, type: .info, NetworkController.Tag)
                
                reaperDemoService = ReaperDemoService()
                
                networkState = .demo
            } else {
                os_log("%s demoMode disabled", log: .network, type: .info, NetworkController.Tag)
                
                host = Defaults.LastGoodHost ?? ""
                
                networkState = .initial
                
                reaperDemoService = nil
            }
        }
    }
    
    var host: String {
        didSet {
            if networkState == .demo { return }
            
            os_log("%s host set", log: .network, type: .info, NetworkController.Tag)
            
            networkState = .initial
        }
    }
    
    private(set) var networkState: NetworkState = .initial {
        didSet {
            handleNetworkState()
        }
    }
    
    func fetchReaperUpdate(with commandIDs: [String], completion: @escaping (Result<ReaperUpdate, NetworkError>) -> Void) {
        guard networkState == .connected || networkState == .demo else {
            completion(.failure(networkState.errorForState()!))
            return
        }
        let updateResource = ReaperUpdateResource(host: host, commandIDs: commandIDs)
        fetchDataFromReaper(for: updateResource, completion: completion)
    }
    
    func fetchReaperMarkersRegions(completion: @escaping (Result<ReaperMarkersRegions, NetworkError>) -> Void) {
        guard networkState == .connected || networkState == .demo else {
            completion(.failure(networkState.errorForState()!))
            return
        }
        let markersRegionsResource = ReaperMarkersRegionsResource(host: host)
        fetchDataFromReaper(for: markersRegionsResource, completion: completion)
    }
    
    func fetchReaperCommandState(with commandID: String, completion: @escaping (Result<ReaperCommandState, NetworkError>) -> Void) {
        guard networkState == .connected || networkState == .demo else {
            completion(.failure(networkState.errorForState()!))
            return
        }
        let commandStateResource = ReaperCommandStateResource(host: host, commandID: commandID)
        fetchDataFromReaper(for: commandStateResource, completion: completion)
    }
    
    func sendCommandToReaper(with commandID: String) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendCommandToReaper", log: .network, type: .info, NetworkController.Tag)
        let reaperCommandResource = ReaperCommandResource(host: host, commandID: commandID)
        sendCommandToReaper(for: reaperCommandResource)
    }
    
    func sendStopToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendStopToReaper", log: .network, type: .info, NetworkController.Tag)
        let stopResource = ReaperStopResource(host: host)
        sendCommandToReaper(for: stopResource)
    }
    
    func sendPlayToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendPlayToReaper", log: .network, type: .info, NetworkController.Tag)
        let playResource = ReaperPlayResource(host: host)
        sendCommandToReaper(for: playResource)
    }
    
    func sendPauseToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendPauseToReaper", log: .network, type: .info, NetworkController.Tag)
        let pauseResource = ReaperPauseResource(host: host)
        sendCommandToReaper(for: pauseResource)
    }
    
    func sendToggleRepeatToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendToggleRepeatToReaper", log: .network, type: .info, NetworkController.Tag)
        let toggleRepeatResource = ReaperToggleRepeatResource(host: host)
        sendCommandToReaper(for: toggleRepeatResource)
    }
    
    func sendRecordToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendRecordToReaper", log: .network, type: .info, NetworkController.Tag)
        let recordResource = ReaperRecordResource(host: host)
        sendCommandToReaper(for: recordResource)
    }
    
    func sendSetPositionToReaper(with position: Double) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendRecordToReaper", log: .network, type: .info, NetworkController.Tag)
        let positionString = String(position)
        let setPositionResource = ReaperSetPosValueResource(host: host, valueString: positionString)
        sendCommandToReaper(for: setPositionResource)
    }
    
    func sendToggleTrackMuteToReaper(for trackIndex: Int) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendToggleTrackMuteToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let toggleTrackMuteResource = ReaperToggleTrackMuteResource(host: host, trackIndex: trackIndexString)
        sendCommandToReaper(for: toggleTrackMuteResource)
    }
    
    func sendToggleTrackSoloToReaper(for trackIndex: Int) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendToggleTrackSoloToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let toggleTrackSoloResource = ReaperToggleTrackSoloResource(host: host, trackIndex: trackIndexString)
        sendCommandToReaper(for: toggleTrackSoloResource)
    }
    
    func sendToggleTrackRecordArmToReaper(for trackIndex: Int) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendToggleTrackRecordArmToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let toggleTrackRecordArmResource = ReaperToggleTrackRecordArmResource(host: host, trackIndex: trackIndexString)
        sendCommandToReaper(for: toggleTrackRecordArmResource)
    }
    
    func sendToggleTrackRecordMonitorToReaper(for trackIndex: Int) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendToggleTrackRecordMonitorToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let toggleTrackRecordMonitorResource = ReaperToggleTrackRecordMonitorResource(host: host, trackIndex: trackIndexString)
        sendCommandToReaper(for: toggleTrackRecordMonitorResource)
    }
    
    func sendToggleTrackFXToReaper(for trackIndex: Int) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendToggleTrackRecordMonitorToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let toggleTrackFXResource = ReaperToggleTrackFXResource(host: host, trackIndex: trackIndexString)
        sendCommandToReaper(for: toggleTrackFXResource)
    }
    
    func sendResetTrackVolumeToReaper(for trackIndex: Int) {
        os_log("%s sendResetTrackVolumeToReaper", log: .network, type: .info, NetworkController.Tag)
        let newVolume = Float(ReaperTrack.VolumeInit)
        sendSetTrackVolumeToReaper(for: trackIndex, with: newVolume)
    }
    
    func sendSetTrackVolumeToReaper(for trackIndex: Int, with volume: Float) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendSetTrackVolumeToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let setTrackVolumeResource = ReaperSetTrackVolumeResource(host: host, trackIndex: trackIndexString, valueString: String(volume))
        sendCommandToReaper(for: setTrackVolumeResource)
    }
    
    func sendResetTrackPanToReaper(for trackIndex: Int) {
        os_log("%s sendResetTrackPanToReaper", log: .network, type: .info, NetworkController.Tag)
        let newPan = Float(ReaperTrack.PanInit)
        sendSetTrackPanToReaper(for: trackIndex, with: newPan)
    }
    
    func sendSetTrackPanToReaper(for trackIndex: Int, with pan: Float) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendSetTrackPanToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let setTrackPanResource = ReaperSetTrackPanResource(host: host, trackIndex: trackIndexString, valueString: String(pan))
        sendCommandToReaper(for: setTrackPanResource)
    }
    
    func sendResetTrackWidthToReaper(for trackIndex: Int) {
        os_log("%s sendResetTrackWidthToReaper", log: .network, type: .info, NetworkController.Tag)
        let newWidth = Float(ReaperTrack.WidthInit)
        sendSetTrackWidthToReaper(for: trackIndex, with: newWidth)
    }
    
    func sendSetTrackWidthToReaper(for trackIndex: Int, with width: Float) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendSetTrackWidthToReaper", log: .network, type: .info, NetworkController.Tag)
        let trackIndexString = String(trackIndex)
        let setTrackWidthResource = ReaperSetTrackWidthResource(host: host, trackIndex: trackIndexString, valueString: String(width))
        sendCommandToReaper(for: setTrackWidthResource)
    }
    
    func sendClearAllPeaksToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendClearAllPeaksToReaper", log: .network, type: .info, NetworkController.Tag)
        let clearPeaksResource = ReaperClearPeaksResource(host: host)
        sendCommandToReaper(for: clearPeaksResource)
    }
    
    func sendUndoToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendUndoToReaper", log: .network, type: .info, NetworkController.Tag)
        let undoResource = ReaperUndoResource(host: host)
        sendCommandToReaper(for: undoResource)
    }
    
    func sendRedoToReaper() {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendRedoToReaper", log: .network, type: .info, NetworkController.Tag)
        let redoResource = ReaperRedoResource(host: host)
        sendCommandToReaper(for: redoResource)
    }
    
    func sendLoopRegionToReaper(start: Double, end: Double) {
        guard networkState == .connected || networkState == .demo else { return }
        os_log("%s sendLoopRegionToReaper", log: .network, type: .info, NetworkController.Tag)
        let reaperRegionLoopResource = ReaperRegionLoopResource(host: host, startPos: start, endPos: end)
        sendCommandToReaper(for: reaperRegionLoopResource)
    }
    
    init(host: String = "", sendService: ReaperSendService = ReaperSendService(),
         fetchService: ReaperFetchService = ReaperFetchService()) {
        os_log("%s init", log: .network, type: .info, NetworkController.Tag)
        
        self.host = host
        
        reaperSendService = sendService
        reaperFetchService = fetchService
        
        wifiMonitor = NWPathMonitor(requiredInterfaceType: .wifi)
        
        wifiMonitor.pathUpdateHandler = { [weak self] path in
            if path.status == .satisfied {
                self?.wifiState = .connected
            } else {
                self?.wifiState = .disconnected
            }
        }
        
        let wifiMonitorQueue = DispatchQueue(label: "wifiMonitor")
        
        os_log("%s starting wifi monitor", log: .network, type: .info, NetworkController.Tag)
        
        wifiMonitor.start(queue: wifiMonitorQueue)
    }
    
    deinit {
        os_log("%s deinit", log: .network, type: .info, NetworkController.Tag)
    }
    
    private let reaperSendService: ReaperSendService
    private let reaperFetchService: ReaperFetchService
    
    private var reaperDemoService: ReaperDemoService?
    
    private var wifiMonitor: NWPathMonitor
    
    private var networkStateObservers: [UUID : (NetworkState) -> Void] = [:]
    
    @discardableResult
    func addNetworkStateObserver<T: AnyObject>(_ observer: T, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken {
        return addNetworkStateObserver(observer, shouldFire: false, closure: closure)
    }
    
    @discardableResult
    func addNetworkStateObserverAndFire<T: AnyObject>(_ observer: T, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken {
        return addNetworkStateObserver(observer, shouldFire: true, closure: closure)
    }
    
    @discardableResult
    private func addNetworkStateObserver<T: AnyObject>(_ observer: T, shouldFire: Bool, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken {
        let id = UUID()

        networkStateObservers[id] = { [weak self, weak observer] networkState in
            guard let _ = observer else {
                self?.networkStateObservers.removeValue(forKey: id)
                
                return
            }

            closure(networkState)
        }

        if shouldFire { closure(networkState) }
        
        return NetworkObserverToken { [weak self] in
            self?.networkStateObservers.removeValue(forKey: id)
        }
    }
    
    private var wifiState: WiFiState = .disconnected {
        didSet {
            if wifiState == .connected {
                os_log("%s wifi connected", log: .network, type: .info, NetworkController.Tag)
            } else {
                os_log("%s wifi disconnected", log: .network, type: .info, NetworkController.Tag)
            }
            
            if networkState == .demo { return }
            
            networkState = .initial
        }
    }
    
    private func handleNetworkState() {
        switch networkState {
        case .initial:
            os_log("%s networkState = initial", log: .network, type: .info, NetworkController.Tag)
            
            if reaperPingTimer != nil { stopReaperPingTimer() }
            
            reaperDemoService?.session.cancelAllRequests()
            reaperFetchService.session.cancelAllRequests()
            reaperSendService.session.cancelAllRequests()
            
            if wifiState == .connected { networkState = .hasWiFi }
        case .hasWiFi:
            os_log("%s networkState = hasWiFi", log: .network, type: .info, NetworkController.Tag)
            
            if !host.isEmpty { networkState = .hasHost }
        case .hasHost:
            os_log("%s networkState = hasHost", log: .network, type: .info, NetworkController.Tag)
            
            startReaperPingTimer()
        case .connected:
            os_log("%s networkState = connected", log: .network, type: .info, NetworkController.Tag)
            
            Defaults.LastGoodHost = host
        case .demo:
            os_log("%s networkState = demo", log: .network, type: .info, NetworkController.Tag)
        }
        
        networkStateObservers.values.forEach { closure in
            closure(networkState)
        }
    }
    
    private func fetchDataFromReaper<Resource: ReaperDataResource>(for resource: Resource, completion: @escaping (Result<Resource.Model, NetworkError>) -> Void) {
        if demoMode {
            reaperDemoService?.fetchData(for: resource) { [weak self] result in
                self?.handleFetchDataResult(for: resource, with: result, completion: completion)
            }
        } else {
            reaperFetchService.fetchData(for: resource) { [weak self] result in
                self?.handleFetchDataResult(for: resource, with: result, completion: completion)
            }
        }
    }
    
    private func handleFetchDataResult<Resource: ReaperDataResource>(for resource: Resource, with result: Result<Resource.Model, NetworkError>, completion: (Result<Resource.Model, NetworkError>) -> Void) {
        switch result {
        case .success:
            completion(result)
        case .failure(let networkError):
            handleNetworkError(for: resource, with: networkError)
            completion(result)
        }
    }
    
    private func sendCommandToReaper(for resource: ReaperResource) {
        if demoMode {
            reaperDemoService?.sendCommand(for: resource) { [weak self] result in
                self?.handleSendCommandResult(for: resource, with: result)
            }
        } else {
            reaperSendService.sendCommand(for: resource) { [weak self] result in
                self?.handleSendCommandResult(for: resource, with: result)
            }
        }
    }
    
    private func handleSendCommandResult(for resource: ReaperResource, with result: Result<Void, NetworkError>) {
        switch result {
        case .success:
            break
        case .failure(let networkError):
            handleNetworkError(for: resource, with: networkError)
        }
    }
    
    private func handleNetworkError(for resource: ReaperResource, with networkError: NetworkError) {
        var errorDescription: String?
        switch networkError {
        case .noWiFi, .noHost, .noReaper, .couldNotCreateURLRequest, .noHTTPURLResponse, .statusCodeError, .noDataReturned:
            errorDescription = networkError.debugDescription
        case .sessionError(let sessionError):
            errorDescription = sessionError.localizedDescription
        case .parsingModel(let parseError):
            errorDescription = parseError.debugDescription
        }
        
        if let description = errorDescription {
            os_log("%s error: %s", log: .network, type: .error, NetworkController.Tag, description)
        }
    }
    
    private weak var reaperPingTimer: Timer?
    private var reaperPingTimerInterval: Double = 1.0
    
    private func startReaperPingTimer() {
        os_log("%s startReaperPingTimer", log: .network, type: .info, NetworkController.Tag)
        
        DispatchQueue.main.async {
            self.reaperPingTimer?.invalidate()
            self.reaperPingTimer = nil
            
            self.reaperPingTimer = Timer.scheduledTimer(withTimeInterval: self.reaperPingTimerInterval, repeats: true) { [weak self] timer in
                self?.onReaperPingTimer()
            }
        }
    }
    
    private func stopReaperPingTimer() {
        os_log("%s stopReaperPingTimer", log: .network, type: .info, NetworkController.Tag)
        
        DispatchQueue.main.async {
            self.reaperPingTimer?.invalidate()
            self.reaperPingTimer = nil
        }
    }
    
    private func onReaperPingTimer() {
        let commandID = NetworkController.CommandIDUsedForPing
        let commandStateResource = ReaperCommandStateResource(host: host, commandID: commandID)
        
        fetchDataFromReaper(for: commandStateResource) { [weak self] result in
            switch result {
            case .success:
                if self?.networkState == .demo { return }
                if self?.networkState != .connected { self?.networkState = .connected }
            case .failure:
                if self?.networkState == .connected { self?.networkState = .initial }
            }
        }
    }
}

fileprivate extension NetworkController {
    private static let Tag = "NetworkController"
    
    private static let CommandIDUsedForPing = "1157"
}
