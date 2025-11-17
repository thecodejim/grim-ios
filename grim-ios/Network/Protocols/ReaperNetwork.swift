
import Foundation

protocol ReaperNetwork {
    var demoMode: Bool {get set}
    var host: String {get set}
    var networkState: NetworkState {get}
    
    func fetchReaperUpdate(with commandIDs: [String], completion: @escaping (Result<ReaperUpdate, NetworkError>) -> Void)
    func fetchReaperMarkersRegions(completion: @escaping (Result<ReaperMarkersRegions, NetworkError>) -> Void)
    func fetchReaperCommandState(with commandID: String, completion: @escaping (Result<ReaperCommandState, NetworkError>) -> Void)
    
    func sendCommandToReaper(with commandID: String)
    func sendStopToReaper()
    func sendPlayToReaper()
    func sendPauseToReaper()
    func sendToggleRepeatToReaper()
    func sendRecordToReaper()
    func sendSetPositionToReaper(with position: Double)
    func sendToggleTrackMuteToReaper(for trackIndex: Int)
    func sendToggleTrackSoloToReaper(for trackIndex: Int)
    func sendToggleTrackRecordArmToReaper(for trackIndex: Int)
    func sendToggleTrackRecordMonitorToReaper(for trackIndex: Int)
    func sendToggleTrackFXToReaper(for trackIndex: Int)
    func sendResetTrackVolumeToReaper(for trackIndex: Int)
    func sendSetTrackVolumeToReaper(for trackIndex: Int, with volume: Float)
    func sendResetTrackPanToReaper(for trackIndex: Int)
    func sendSetTrackPanToReaper(for trackIndex: Int, with pan: Float)
    func sendResetTrackWidthToReaper(for trackIndex: Int)
    func sendSetTrackWidthToReaper(for trackIndex: Int, with width: Float)
    func sendClearAllPeaksToReaper()
    func sendUndoToReaper()
    func sendRedoToReaper()
    func sendLoopRegionToReaper(start: Double, end: Double)
    
    @discardableResult
    func addNetworkStateObserver<T: AnyObject>(_ observer: T, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken
    
    @discardableResult
    func addNetworkStateObserverAndFire<T: AnyObject>(_ observer: T, closure: @escaping (NetworkState) -> Void) -> NetworkObserverToken
}
