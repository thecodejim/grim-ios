
import Foundation

class MockNetworkController: ReaperNetwork {
    private var _demoMode = false
    var demoMode: Bool {
        get {
            return _demoMode
        }
        set {
            _demoMode = newValue
        }
    }
    
    private var _host = ""
    var host: String {
        get {
            return _host
        }
        set {
            _host = newValue
        }
    }
    
    var networkState: NetworkState {
        return NetworkState.connected
    }
    
    var fetchReaperUpdateWasCalled: (Bool, [String]) = (false, [])
    var fetchReaperMarkersRegionsWasCalled = false
    var fetchReaperCommandStateWasCalled: (Bool, String) = (false, "")
    var sendCommandToReaperWasCalled: (Bool, String) = (false, "")
    var sendStopToReaperWasCalled = false
    var sendPlayToReaperWasCalled = false
    var sendPauseToReaperWasCalled = false
    var sendToggleRepeatToReaperWasCalled = false
    var sendRecordToReaperWasCalled = false
    var sendSetPositionToReaperWasCalled: (Bool, Double) = (false, -1.0)
    var sendToggleTrackMuteToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendToggleTrackSoloToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendToggleTrackRecordArmToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendToggleTrackRecordMonitorToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendToggleTrackFXToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendResetTrackVolumeToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendSetTrackVolumeToReaperWasCalled: (Bool, Int, Float) = (false, -1, -1.0)
    var sendResetTrackPanToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendSetTrackPanToReaperWasCalled: (Bool, Int, Float) = (false, -1, -1.0)
    var sendResetTrackWidthToReaperWasCalled: (Bool, Int) = (false, -1)
    var sendSetTrackWidthToReaperWasCalled: (Bool, Int, Float) = (false, -1, -1.0)
    var sendClearAllPeaksToReaperWasCalled = false
    var sendUndoToReaperWasCalled = false
    var sendRedoToReaperWasCalled = false
    var sendLoopRegionToReaperWasCalled: (Bool, Double, Double) = (false, -1.0, -1.0)
    
    func fetchReaperUpdate(with commandIDs: [String], completion: @escaping (Result<ReaperUpdate, NetworkError>) -> Void) {
        fetchReaperUpdateWasCalled = (true, commandIDs)
    }
    
    func fetchReaperMarkersRegions(completion: @escaping (Result<ReaperMarkersRegions, NetworkError>) -> Void) {
        fetchReaperMarkersRegionsWasCalled = true
    }
    
    func fetchReaperCommandState(with commandID: String, completion: @escaping (Result<ReaperCommandState, NetworkError>) -> Void) {
        fetchReaperCommandStateWasCalled = (true, commandID)
    }
    
    func sendCommandToReaper(with commandID: String) {
        sendCommandToReaperWasCalled = (true, commandID)
    }
    
    func sendStopToReaper() {
        sendStopToReaperWasCalled = true
    }
    
    func sendPlayToReaper() {
        sendPlayToReaperWasCalled = true
    }
           
    func sendPauseToReaper() {
        sendPauseToReaperWasCalled = true
    }
    
    func sendToggleRepeatToReaper() {
        sendToggleRepeatToReaperWasCalled = true
    }
    
    func sendRecordToReaper() {
        sendRecordToReaperWasCalled = true
    }
    
    func sendSetPositionToReaper(with position: Double) {
        sendSetPositionToReaperWasCalled = (true, position)
    }
    
    func sendToggleTrackMuteToReaper(for trackIndex: Int) {
        sendToggleTrackMuteToReaperWasCalled = (true, trackIndex)
    }
    
    func sendToggleTrackSoloToReaper(for trackIndex: Int) {
        sendToggleTrackSoloToReaperWasCalled = (true, trackIndex)
    }
    
    func sendToggleTrackRecordArmToReaper(for trackIndex: Int) {
        sendToggleTrackRecordArmToReaperWasCalled = (true, trackIndex)
    }
    
    func sendToggleTrackRecordMonitorToReaper(for trackIndex: Int) {
        sendToggleTrackRecordMonitorToReaperWasCalled = (true, trackIndex)
    }
    
    func sendToggleTrackFXToReaper(for trackIndex: Int) {
        sendToggleTrackFXToReaperWasCalled = (true, trackIndex)
    }
    
    func sendResetTrackVolumeToReaper(for trackIndex: Int) {
        sendResetTrackVolumeToReaperWasCalled = (true, trackIndex)
    }
    
    func sendSetTrackVolumeToReaper(for trackIndex: Int, with volume: Float) {
        sendSetTrackVolumeToReaperWasCalled = (true, trackIndex, volume)
    }
    
    func sendResetTrackPanToReaper(for trackIndex: Int) {
        sendResetTrackPanToReaperWasCalled = (true, trackIndex)
    }
    
    func sendSetTrackPanToReaper(for trackIndex: Int, with pan: Float) {
        sendSetTrackPanToReaperWasCalled = (true, trackIndex, pan)
    }
    
    func sendResetTrackWidthToReaper(for trackIndex: Int) {
        sendResetTrackWidthToReaperWasCalled = (true, trackIndex)
    }
    
    func sendSetTrackWidthToReaper(for trackIndex: Int, with width: Float) {
        sendSetTrackWidthToReaperWasCalled = (true, trackIndex, width)
    }
    
    func sendClearAllPeaksToReaper() {
        sendClearAllPeaksToReaperWasCalled = true
    }
    
    func sendUndoToReaper() {
        sendUndoToReaperWasCalled = true
    }
    
    func sendRedoToReaper() {
        sendRedoToReaperWasCalled = true
    }
    
    func sendLoopRegionToReaper(start: Double, end: Double) {
        sendLoopRegionToReaperWasCalled = (true, start, end)
    }
    
    func addNetworkStateObserver<T>(_ observer: T, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken where T : AnyObject {
        return NetworkObserverToken {}
    }
    
    func addNetworkStateObserverAndFire<T>(_ observer: T, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken where T : AnyObject {
        return NetworkObserverToken {}
    }
}
