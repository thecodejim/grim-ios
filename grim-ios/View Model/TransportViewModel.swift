
import Foundation

class TransportViewModel {
    enum PlayButtonState {
        case stopped
        case playing
        case paused
    }
    
    enum PauseButtonState {
        case unpaused
        case paused
    }
    
    enum RecordButtonState: Int {
        case stopped
        case recording
        case paused
    }
    
    var networkController: ReaperNetwork
    
    var model: (transport: ReaperTransport, beatPos: ReaperBeatPos) {
        didSet {
            onDidSetModel()
        }
    }
    
    var positionText = Dynamic("")
    
    var isRepeatButtonEnabled = Dynamic(false)
    
    var playButtonState = Dynamic(PlayButtonState.stopped)
    var pauseButtonState = Dynamic(PauseButtonState.unpaused)
    var recordButtonState = Dynamic(RecordButtonState.stopped)
    
    func pressUndoButton() {
        networkController.sendUndoToReaper()
    }
    
    func pressRedoButton() {
        networkController.sendRedoToReaper()
    }
    
    func pressToggleRepeatButton() {
        networkController.sendToggleRepeatToReaper()
    }
    
    func pressStopButton() {
        networkController.sendStopToReaper()
    }
    
    func pressPlayButton() {
        networkController.sendPlayToReaper()
    }
    
    func pressPauseButton() {
        networkController.sendPauseToReaper()
    }
    
    func pressRecordButton() {
        networkController.sendRecordToReaper()
    }
    
    init(network: ReaperNetwork, model: (ReaperTransport, ReaperBeatPos)) {
        self.networkController = network
        self.model = model
        
        onDidSetModel()
    }
    
    private func onDidSetModel() {
        let reaperTransport = model.transport
        
        positionText.value = reaperTransport.positionString
        isRepeatButtonEnabled.value = reaperTransport.isRepeatOn
        
        switch reaperTransport.playstate {
        case .stopped:
            playButtonState.value = .stopped
            pauseButtonState.value = .unpaused
            recordButtonState.value = .stopped
        case .playing:
            playButtonState.value = .playing
            pauseButtonState.value = .unpaused
            recordButtonState.value = .stopped
        case .paused:
            playButtonState.value = .paused
            pauseButtonState.value = .paused
            recordButtonState.value = .stopped
        case .recording:
            playButtonState.value = .playing
            pauseButtonState.value = .unpaused
            recordButtonState.value = .recording
        case .recordingPaused:
            playButtonState.value = .paused
            pauseButtonState.value = .paused
            recordButtonState.value = .paused
        }
    }
}
