
import XCTest

class TransportViewModelTests: XCTestCase {
    let transportModelInit = (ReaperTransport.InitModel(), ReaperBeatPos.InitModel())
    
    var mockNetworkController: MockNetworkController!
    
    override func setUp() {
        mockNetworkController = MockNetworkController()
    }

    override func tearDown() {
        mockNetworkController = nil
    }
    
    func testViewModelCorrectlySetsPositionText() {
        let transportLine = "TRANSPORT\t1\t13.771323\t1\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.positionText.value, transportModel.positionString)
    }
    
    func testViewModelCorrectlySetsIsRepeatButtonEnabled() {
        let transportLine = "TRANSPORT\t1\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.isRepeatButtonEnabled.value, transportModel.isRepeatOn)
    }
    
    func testViewModelCorrectlySetsPlayButtonStateWhenPlaystateIsStopped() {
        let transportLine = "TRANSPORT\t0\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.playButtonState.value, TransportViewModel.PlayButtonState.stopped)
    }
    
    func testViewModelCorrectlySetsPlayButtonStateWhenPlaystateIsPlaying() {
        let transportLine = "TRANSPORT\t1\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.playButtonState.value, TransportViewModel.PlayButtonState.playing)
    }
    
    func testViewModelCorrectlySetsPlayButtonStateWhenPlaystateIsPaused() {
        let transportLine = "TRANSPORT\t2\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.playButtonState.value, TransportViewModel.PlayButtonState.paused)
    }
    
    func testViewModelCorrectlySetsPlayButtonStateWhenPlaystateIsRecording() {
        let transportLine = "TRANSPORT\t5\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.playButtonState.value, TransportViewModel.PlayButtonState.playing)
    }
    
    func testViewModelCorrectlySetsPlayButtonStateWhenPlaystateIsRecordingPaused() {
        let transportLine = "TRANSPORT\t6\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.playButtonState.value, TransportViewModel.PlayButtonState.paused)
    }
    
    func testViewModelCorrectlySetsPauseButtonStateWhenPlaystateIsStopped() {
        let transportLine = "TRANSPORT\t0\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.pauseButtonState.value, TransportViewModel.PauseButtonState.unpaused)
    }
    
    func testViewModelCorrectlySetsPauseButtonStateWhenPlaystateIsPlaying() {
        let transportLine = "TRANSPORT\t1\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.pauseButtonState.value, TransportViewModel.PauseButtonState.unpaused)
    }
    
    func testViewModelCorrectlySetsPauseButtonStateWhenPlaystateIsPaused() {
        let transportLine = "TRANSPORT\t2\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.pauseButtonState.value, TransportViewModel.PauseButtonState.paused)
    }
    
    func testViewModelCorrectlySetsPauseButtonStateWhenPlaystateIsRecording() {
        let transportLine = "TRANSPORT\t5\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.pauseButtonState.value, TransportViewModel.PauseButtonState.unpaused)
    }
    
    func testViewModelCorrectlySetsPauseButtonStateWhenPlaystateIsRecordingPaused() {
        let transportLine = "TRANSPORT\t6\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.pauseButtonState.value, TransportViewModel.PauseButtonState.paused)
    }
    
    func testViewModelCorrectlySetsRecordButtonStateWhenPlaystateIsStopped() {
        let transportLine = "TRANSPORT\t0\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.recordButtonState.value, TransportViewModel.RecordButtonState.stopped)
    }
    
    func testViewModelCorrectlySetsRecordButtonStateWhenPlaystateIsPlaying() {
        let transportLine = "TRANSPORT\t1\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.recordButtonState.value, TransportViewModel.RecordButtonState.stopped)
    }
    
    func testViewModelCorrectlySetsRecordButtonStateWhenPlaystateIsPaused() {
        let transportLine = "TRANSPORT\t2\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.recordButtonState.value, TransportViewModel.RecordButtonState.stopped)
    }
    
    func testViewModelCorrectlySetsRecordButtonStateWhenPlaystateIsRecording() {
        let transportLine = "TRANSPORT\t5\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.recordButtonState.value, TransportViewModel.RecordButtonState.recording)
    }
    
    func testViewModelCorrectlySetsRecordButtonStateWhenPlaystateIsRecordingPaused() {
        let transportLine = "TRANSPORT\t6\t13.771323\t0\t5.1.07\t5.1.07"
        let transportModel = try! ReaperTransport(from: transportLine)
        let beatPosModel = ReaperBeatPos.InitModel()
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: (transportModel, beatPosModel))
        
        XCTAssertEqual(transportViewModel.recordButtonState.value, TransportViewModel.RecordButtonState.paused)
    }
    
    func testViewModelCallsSendUndoToReaperWhenPressUndoButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressUndoButton()
        
        XCTAssertTrue(mockNetworkController!.sendUndoToReaperWasCalled)
    }
    
    func testViewModelCallsSendRedoToReaperWhenPressRedoButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressRedoButton()
        
        XCTAssertTrue(mockNetworkController!.sendRedoToReaperWasCalled)
    }
    
    func testViewModelCallsSendToggleRepeatToReaperWhenPressToggleRepeatButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressToggleRepeatButton()
        
        XCTAssertTrue(mockNetworkController!.sendToggleRepeatToReaperWasCalled)
    }
    
    func testViewModelCallsSendStopToReaperWhenPressStopButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressStopButton()
        
        XCTAssertTrue(mockNetworkController!.sendStopToReaperWasCalled)
    }
    
    func testViewModelCallsSendPlayToReaperWhenPressPlayButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressPlayButton()
        
        XCTAssertTrue(mockNetworkController!.sendPlayToReaperWasCalled)
    }
    
    func testViewModelCallsSendPauseToReaperWhenPressPauseButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressPauseButton()
        
        XCTAssertTrue(mockNetworkController!.sendPauseToReaperWasCalled)
    }
    
    func testViewModelCallsSendRecordToReaperWhenPressRecordButtonIsCalled() {
        let transportViewModel = TransportViewModel(network: mockNetworkController, model: transportModelInit)
        
        transportViewModel.pressRecordButton()
        
        XCTAssertTrue(mockNetworkController!.sendRecordToReaperWasCalled)
    }
}
