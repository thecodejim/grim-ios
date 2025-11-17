
import XCTest

class MixerCellViewModelTests: XCTestCase {
    var mockNetworkController: MockNetworkController!
    
    override func setUp() {
        mockNetworkController = MockNetworkController()
    }

    override func tearDown() {
        mockNetworkController = nil
    }

    
    func testViewModelCorrectlySetsColorHexString() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedColorHexString = "14271C2"
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.colorHexString.value, expectedColorHexString)
    }
    
    func testViewModelCorrectlySetsTrackNumberText() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedtrackNumberText = "2"
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.trackNumberText.value, expectedtrackNumberText)
    }
    
    func testViewModelCorrectlySetsTrackNumberTextWhenTrackIsMaster() {
        let trackLine = "TRACK\t0\tMASTER\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedtrackNumberText = "M"
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.trackNumberText.value, expectedtrackNumberText)
    }
    
    func testViewModelCorrectlySetsTrackNameText() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedtrackNameText = "intro"
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.trackNameText.value, expectedtrackNameText)
    }
    
    func testViewModelCorrectlySetsIsTrackFolderIconHiddenWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedIsTrackFolderIconHidden = true
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.isTrackFolderIconHidden.value, expectedIsTrackFolderIconHidden)
    }
    
    func testViewModelCorrectlySetsIsTrackFolderIconHiddenWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedIsTrackFolderIconHidden = false
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.isTrackFolderIconHidden.value, expectedIsTrackFolderIconHidden)
    }
    
    func testViewModelCorrectlySetsLastMeterPeak() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedLastMeterPeak = -8.90
        
        XCTAssertEqual(mixerCellViewModel.lastMeterPeak.value, expectedLastMeterPeak, accuracy: 0.01)
    }
    
    func testViewModelCorrectlySetsLastMeterPos() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedLastMeterPos = 0.69
        
        XCTAssertEqual(mixerCellViewModel.lastMeterPos.value, expectedLastMeterPos, accuracy: 0.01)
    }
    
    func testViewModelCorrectlySetsIsLastMeterPeakInTheRedWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsLastMeterPeakInTheRed = false
        
        XCTAssertEqual(mixerCellViewModel.isLastMeterPeakInTheRed.value, expectedIsLastMeterPeakInTheRed)
    }
    
    func testViewModelCorrectlySetsIsLastMeterPeakInTheRedWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsLastMeterPeakInTheRed = true
        
        XCTAssertEqual(mixerCellViewModel.isLastMeterPeakInTheRed.value, expectedIsLastMeterPeakInTheRed)
    }
    
    func testViewModelCorrectlySetsVolumeSliderUnitIntervalValue() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedVolumeSliderUnitIntervalValue = Float(0.64)
        
        XCTAssertEqual(mixerCellViewModel.volumeSliderUnitIntervalValue.value, expectedVolumeSliderUnitIntervalValue, accuracy: 0.01)
    }
    
    func testViewModelCorrectlySetsPanSliderIntervalValue() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedPanSliderIntervalValue = Float(-1.00)
        
        XCTAssertEqual(mixerCellViewModel.panSliderIntervalValue.value, expectedPanSliderIntervalValue, accuracy: 0.01)
    }
    
    func testViewModelCorrectlySetsWidthSliderIntervalValue() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedWidthSliderIntervalValue = Float(1.00)
        
        XCTAssertEqual(mixerCellViewModel.widthSliderIntervalValue.value, expectedWidthSliderIntervalValue, accuracy: 0.01)
    }
    
    func testViewModelCorrectlySetsIsWidthSliderHiddenWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsWidthSliderHidden = false
        
        XCTAssertEqual(mixerCellViewModel.isWidthSliderHidden.value, expectedIsWidthSliderHidden)
    }
    
    func testViewModelCorrectlySetsIsWidthSliderHiddenWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t0\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsWidthSliderHidden = true
        
        XCTAssertEqual(mixerCellViewModel.isWidthSliderHidden.value, expectedIsWidthSliderHidden)
    }
    
    func testViewModelCorrectlySetsPanSliderThumbLabelTextWhenPanModeIsDefault() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t0\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedPanSliderThumbLabelText = "P"
        
        XCTAssertEqual(mixerCellViewModel.panSliderThumbLabelText.value, expectedPanSliderThumbLabelText)
    }
    
    func testViewModelCorrectlySetsPanSliderThumbLabelTextWhenPanModeIsDualPan() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedPanSliderThumbLabelText = "L"
        
        XCTAssertEqual(mixerCellViewModel.panSliderThumbLabelText.value, expectedPanSliderThumbLabelText)
    }
    
    func testViewModelCorrectlySetsWidthSliderThumbLabelTextWhenPanModeIsDefault() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t0\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedWidthSliderThumbLabelText = "W"
        
        XCTAssertEqual(mixerCellViewModel.widthSliderThumbLabelText.value, expectedWidthSliderThumbLabelText)
    }
    
    func testViewModelCorrectlySetsWidthSliderThumbLabelTextWhenPanModeIsDualPan() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedWidthSliderThumbLabelText = "R"
        
        XCTAssertEqual(mixerCellViewModel.widthSliderThumbLabelText.value, expectedWidthSliderThumbLabelText)
    }
    
    func testViewModelCorrectlySetsIsRecordArmButtonEnabledWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t3\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsRecordArmButtonEnabled = false
        
        XCTAssertEqual(mixerCellViewModel.isRecordArmButtonEnabled.value, expectedIsRecordArmButtonEnabled)
    }
    
    func testViewModelCorrectlySetsIsRecordArmButtonEnabledWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t66\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsRecordArmButtonEnabled = true
        
        XCTAssertEqual(mixerCellViewModel.isRecordArmButtonEnabled.value, expectedIsRecordArmButtonEnabled)
    }
    
    func testViewModelCorrectlySetsRecordMonitorButtonStateWhenRecordMonitorIsOff() {
        let trackLine = "TRACK\t2\tintro\t66\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedRecordMonitorButtonState = MixerCellViewModel.RecordMonitorButtonState.off
        
        XCTAssertEqual(mixerCellViewModel.recordMonitorButtonState.value, expectedRecordMonitorButtonState)
    }
    
    func testViewModelCorrectlySetsRecordMonitorButtonStateWhenRecordMonitorIsOn() {
        let trackLine = "TRACK\t2\tintro\t130\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedRecordMonitorButtonState = MixerCellViewModel.RecordMonitorButtonState.on
        
        XCTAssertEqual(mixerCellViewModel.recordMonitorButtonState.value, expectedRecordMonitorButtonState)
    }
    
    func testViewModelCorrectlySetsRecordMonitorButtonStateWhenRecordMonitorIsAuto() {
        let trackLine = "TRACK\t2\tintro\t258\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedRecordMonitorButtonState = MixerCellViewModel.RecordMonitorButtonState.auto
        
        XCTAssertEqual(mixerCellViewModel.recordMonitorButtonState.value, expectedRecordMonitorButtonState)
    }
    
    func testViewModelCorrectlySetsIsRecordArmButtonHiddenWhenItIs() {
        let trackLine = "TRACK\t0\tMASTER\t4\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsRecordArmButtonHidden = true
        
        XCTAssertEqual(mixerCellViewModel.isRecordArmButtonHidden.value, expectedIsRecordArmButtonHidden)
    }
    
    func testViewModelCorrectlySetsIsRecordArmButtonHiddenWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t4\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsRecordArmButtonHidden = false
        
        XCTAssertEqual(mixerCellViewModel.isRecordArmButtonHidden.value, expectedIsRecordArmButtonHidden)
    }
    
    func testViewModelCorrectlySetsIsRecordMonitorButtonHiddenWhenItIs() {
        let trackLine = "TRACK\t0\tMASTER\t4\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsRecordMonitorButtonHidden = true
        
        XCTAssertEqual(mixerCellViewModel.isRecordMonitorButtonHidden.value, expectedIsRecordMonitorButtonHidden)
    }
    
    func testViewModelCorrectlySetsIsRecordMonitorButtonHiddenWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t4\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsRecordMonitorButtonHidden = false
        
        XCTAssertEqual(mixerCellViewModel.isRecordMonitorButtonHidden.value, expectedIsRecordMonitorButtonHidden)
    }
    
    func testViewModelCorrectlySetsIsMuteButtonEnabledWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t4\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsMuteButtonEnabled = false
        
        XCTAssertEqual(mixerCellViewModel.isMuteButtonEnabled.value, expectedIsMuteButtonEnabled)
    }
    
    func testViewModelCorrectlySetsIsMuteButtonEnabledWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t10\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsMuteButtonEnabled = true
        
        XCTAssertEqual(mixerCellViewModel.isMuteButtonEnabled.value, expectedIsMuteButtonEnabled)
    }
    
    func testViewModelCorrectlySetsIsSoloButtonEnabledWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t4\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsSoloButtonEnabled = false
        
        XCTAssertEqual(mixerCellViewModel.isSoloButtonEnabled.value, expectedIsSoloButtonEnabled)
    }
    
    func testViewModelCorrectlySetsIsSoloButtonEnabledWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t50\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsSoloButtonEnabled = true
        
        XCTAssertEqual(mixerCellViewModel.isSoloButtonEnabled.value, expectedIsSoloButtonEnabled)
    }
    
    func testViewModelCorrectlySetsIsFXButtonEnabledWhenItIsNot() {
        let trackLine = "TRACK\t2\tintro\t2\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsFXButtonEnabled = false
        
        XCTAssertEqual(mixerCellViewModel.isFXButtonEnabled.value, expectedIsFXButtonEnabled)
    }
    
    func testViewModelCorrectlySetsIsFXButtonEnabledWhenItIs() {
        let trackLine = "TRACK\t2\tintro\t6\t0.685131\t-1.000000\t10\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        let expectedIsFXButtonEnabled = true
        
        XCTAssertEqual(mixerCellViewModel.isFXButtonEnabled.value, expectedIsFXButtonEnabled)
    }
    
    func testViewStateIsInitiallyView1() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedViewState = MixerCellViewModel.ViewState.view1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        XCTAssertEqual(mixerCellViewModel.viewState.value, expectedViewState)
    }
    
    func testTappingCellOnceChangesViewStateToView2() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedViewState = MixerCellViewModel.ViewState.view2
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.tapCell()
        
        XCTAssertEqual(mixerCellViewModel.viewState.value, expectedViewState)
    }
    
    func testTappingCellTwiceChangesViewStateToView3() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedViewState = MixerCellViewModel.ViewState.view3
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.tapCell()
        mixerCellViewModel.tapCell()
        
        XCTAssertEqual(mixerCellViewModel.viewState.value, expectedViewState)
    }
    
    func testTappingCellThreeTimesChangesViewStateToView1() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let expectedViewState = MixerCellViewModel.ViewState.view1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.tapCell()
        mixerCellViewModel.tapCell()
        mixerCellViewModel.tapCell()
        
        XCTAssertEqual(mixerCellViewModel.viewState.value, expectedViewState)
    }
    
    func testViewModelCallsOnPressRecordArmButtonWithCorrectTrackNumberWhenRecordButtonIsPressed() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        var onPressRecordArmButtonWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onPressRecordArmButton = { trackNumber in
            onPressRecordArmButtonWasCalled = true
            actualTrackNumber = trackNumber
        }
        
        mixerCellViewModel.pressRecordButton()
        
        XCTAssertEqual(onPressRecordArmButtonWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnPressRecordMonitorButtonWithCorrectTrackNumberWhenRecordMonitorButtonIsPressed() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        var onPressRecordMonitorButtonWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onPressRecordMonitorButton = { trackNumber in
            onPressRecordMonitorButtonWasCalled = true
            actualTrackNumber = trackNumber
        }
        
        mixerCellViewModel.pressRecordMonitor()
        
        XCTAssertEqual(onPressRecordMonitorButtonWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnPressMuteButtonWithCorrectTrackNumberWhenMuteButtonIsPressed() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        var onPressMuteButtonWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onPressMuteButton = { trackNumber in
            onPressMuteButtonWasCalled = true
            actualTrackNumber = trackNumber
        }
        
        mixerCellViewModel.pressMuteButton()
        
        XCTAssertEqual(onPressMuteButtonWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnPressSoloButtonWithCorrectTrackNumberWhenSoloButtonIsPressed() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        var onPressSoloButtonWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onPressSoloButton = { trackNumber in
            onPressSoloButtonWasCalled = true
            actualTrackNumber = trackNumber
        }
        
        mixerCellViewModel.pressSoloButton()
        
        XCTAssertEqual(onPressSoloButtonWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnPressFXButtonWithCorrectTrackNumberWhenFXButtonIsPressed() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        var onPressFXButtonWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onPressFXButton = { trackNumber in
            onPressFXButtonWasCalled = true
            actualTrackNumber = trackNumber
        }
        
        mixerCellViewModel.pressFXButton()
        
        XCTAssertEqual(onPressFXButtonWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnSetTrackVolumeWithCorrectValuesWhenSetTrackVolumeIsCalledWithMaxVolume() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackVolumeWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackVolume = Float(4.0)
        var actualTrackVolume = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackVolume = { trackNumber, volume in
            onSetTrackVolumeWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackVolume = volume
        }

        mixerCellViewModel.setTrackVolume(with: 1.0)

        XCTAssertEqual(onSetTrackVolumeWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackVolume, expectedTrackVolume)
    }
    
    func testViewModelCallsOnSetTrackVolumeWithCorrectValuesWhenSetTrackVolumeIsCalledWithMinVolume() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackVolumeWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackVolume = Float(0.0)
        var actualTrackVolume = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackVolume = { trackNumber, volume in
            onSetTrackVolumeWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackVolume = volume
        }

        mixerCellViewModel.setTrackVolume(with: 0.0)

        XCTAssertEqual(onSetTrackVolumeWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackVolume, expectedTrackVolume)
    }
    
    func testViewModelCallsOnSetTrackPanWithCorrectValuesWhenSetTrackPanIsCalledWithMaxRightPan() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackPanWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackPan = Float(1.0)
        var actualTrackPan = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackPan = { trackNumber, pan in
            onSetTrackPanWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackPan = pan
        }

        mixerCellViewModel.setTrackPan(with: 1.0)

        XCTAssertEqual(onSetTrackPanWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackPan, expectedTrackPan)
    }
    
    func testViewModelCallsOnSetTrackPanWithCorrectValuesWhenSetTrackPanIsCalledWithCenterPan() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackPanWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackPan = Float(0.0)
        var actualTrackPan = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackPan = { trackNumber, pan in
            onSetTrackPanWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackPan = pan
        }

        mixerCellViewModel.setTrackPan(with: 0.0)

        XCTAssertEqual(onSetTrackPanWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackPan, expectedTrackPan)
    }
    
    func testViewModelCallsOnSetTrackPanWithCorrectValuesWhenSetTrackPanIsCalledWithMaxLeftPan() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackPanWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackPan = Float(-1.0)
        var actualTrackPan = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackPan = { trackNumber, pan in
            onSetTrackPanWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackPan = pan
        }

        mixerCellViewModel.setTrackPan(with: -1.0)

        XCTAssertEqual(onSetTrackPanWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackPan, expectedTrackPan)
    }
    
    func testViewModelCallsOnSetTrackWidthWithCorrectValuesWhenSetTrackWidthIsCalledWithMaxRightWidth() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackWidthWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackWidth = Float(1.0)
        var actualTrackWidth = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackWidth = { trackNumber, width in
            onSetTrackWidthWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackWidth = width
        }

        mixerCellViewModel.setTrackWidth(with: 1.0)

        XCTAssertEqual(onSetTrackWidthWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackWidth, expectedTrackWidth)
    }
    
    func testViewModelCallsOnSetTrackWidthWithCorrectValuesWhenSetTrackWidthIsCalledWithCenterWidth() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackWidthWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackWidth = Float(0.0)
        var actualTrackWidth = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackWidth = { trackNumber, width in
            onSetTrackWidthWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackWidth = width
        }

        mixerCellViewModel.setTrackWidth(with: 0.0)

        XCTAssertEqual(onSetTrackWidthWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackWidth, expectedTrackWidth)
    }
    
    func testViewModelCallsOnSetTrackWidthWithCorrectValuesWhenSetTrackWidthIsCalledWithMaxLeftWidth() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onSetTrackWidthWasCalled = false

        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let expectedTrackWidth = Float(-1.0)
        var actualTrackWidth = Float(-1.0)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onSetTrackWidth = { trackNumber, width in
            onSetTrackWidthWasCalled = true
            actualTrackNumber = trackNumber
            actualTrackWidth = width
        }

        mixerCellViewModel.setTrackWidth(with: -1.0)

        XCTAssertEqual(onSetTrackWidthWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
        XCTAssertEqual(actualTrackWidth, expectedTrackWidth)
    }
    
    func testViewModelCallsOnPressLastMeterPeakResetButtonWhenPressLastMeterPeakResetButtonIsCalled() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onPressLastMeterPeakResetButton = false
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onPressLastMeterPeakResetButton = {
            onPressLastMeterPeakResetButton = true
        }

        mixerCellViewModel.pressLastMeterPeakResetButton()

        XCTAssertEqual(onPressLastMeterPeakResetButton, true)
    }
    
    func testViewModelCallsOnDoubleTapVolumeSliderThumbWhenDoubleTapVolumeSliderThumbIsCalled() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onDoubleTapVolumeSliderThumbWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onDoubleTapVolumeSliderThumb = { trackNumber in
            onDoubleTapVolumeSliderThumbWasCalled = true
            actualTrackNumber = trackNumber
        }

        mixerCellViewModel.doubleTapVolumeSliderThumb()

        XCTAssertEqual(onDoubleTapVolumeSliderThumbWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnDoubleTapPanSliderThumbWhenDoubleTapPanSliderThumbIsCalled() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onDoubleTapPanSliderThumbWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onDoubleTapPanSliderThumb = { trackNumber in
            onDoubleTapPanSliderThumbWasCalled = true
            actualTrackNumber = trackNumber
        }

        mixerCellViewModel.doubleTapPanSliderThumb()

        XCTAssertEqual(onDoubleTapPanSliderThumbWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testViewModelCallsOnDoubleTapWidthSliderThumbWhenDoubleTapWidthSliderThumbIsCalled() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)

        var onDoubleTapWidthSliderThumbWasCalled = false
        
        let expectedTrackNumber = 2
        var actualTrackNumber = -1
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        mixerCellViewModel.onDoubleTapWidthSliderThumb = { trackNumber in
            onDoubleTapWidthSliderThumbWasCalled = true
            actualTrackNumber = trackNumber
        }

        mixerCellViewModel.doubleTapWidthSliderThumb()

        XCTAssertEqual(onDoubleTapWidthSliderThumbWasCalled, true)
        XCTAssertEqual(actualTrackNumber, expectedTrackNumber)
    }
    
    func testUnbindAllUnbindsEveryListener() {
        let trackLine = "TRACK\t2\tintro\t0\t0.685131\t-1.000000\t-89\t-165\t1.000000\t6\t0\t0\t0\t21131714"
        let reaperTrackModel = try! ReaperTrack(from: trackLine)
        
        let mixerCellViewModel = MixerCellViewModel(model: reaperTrackModel)
        
        mixerCellViewModel.viewState.bind { let _ = $0 }
        mixerCellViewModel.colorHexString.bind { let _ = $0 }
        mixerCellViewModel.trackNumberText.bind { let _ = $0 }
        mixerCellViewModel.trackNameText.bind { let _ = $0 }
        mixerCellViewModel.isTrackFolderIconHidden.bind { let _ = $0 }
        mixerCellViewModel.lastMeterPeak.bind { let _ = $0 }
        mixerCellViewModel.lastMeterPos.bind { let _ = $0 }
        mixerCellViewModel.isLastMeterPeakInTheRed.bind { let _ = $0 }
        mixerCellViewModel.volumeSliderUnitIntervalValue.bind { let _ = $0 }
        mixerCellViewModel.panSliderIntervalValue.bind { let _ = $0 }
        mixerCellViewModel.widthSliderIntervalValue.bind { let _ = $0 }
        mixerCellViewModel.isWidthSliderHidden.bind { let _ = $0 }
        mixerCellViewModel.panSliderThumbLabelText.bind { let _ = $0 }
        mixerCellViewModel.widthSliderThumbLabelText.bind { let _ = $0 }
        mixerCellViewModel.isRecordArmButtonEnabled.bind { let _ = $0 }
        mixerCellViewModel.recordMonitorButtonState.bind { let _ = $0 }
        mixerCellViewModel.isRecordArmButtonHidden.bind { let _ = $0 }
        mixerCellViewModel.isRecordMonitorButtonHidden.bind { let _ = $0 }
        mixerCellViewModel.isMuteButtonEnabled.bind { let _ = $0 }
        mixerCellViewModel.isSoloButtonEnabled.bind { let _ = $0 }
        mixerCellViewModel.isFXButtonEnabled.bind { let _ = $0 }
        
        mixerCellViewModel.unbindAll()
        
        XCTAssert(mixerCellViewModel.viewState.listener == nil)
        XCTAssert(mixerCellViewModel.colorHexString.listener == nil)
        XCTAssert(mixerCellViewModel.trackNumberText.listener == nil)
        XCTAssert(mixerCellViewModel.trackNameText.listener == nil)
        XCTAssert(mixerCellViewModel.isTrackFolderIconHidden.listener == nil)
        XCTAssert(mixerCellViewModel.lastMeterPeak.listener == nil)
        XCTAssert(mixerCellViewModel.lastMeterPos.listener == nil)
        XCTAssert(mixerCellViewModel.isLastMeterPeakInTheRed.listener == nil)
        XCTAssert(mixerCellViewModel.volumeSliderUnitIntervalValue.listener == nil)
        XCTAssert(mixerCellViewModel.panSliderIntervalValue.listener == nil)
        XCTAssert(mixerCellViewModel.widthSliderIntervalValue.listener == nil)
        XCTAssert(mixerCellViewModel.isWidthSliderHidden.listener == nil)
        XCTAssert(mixerCellViewModel.panSliderThumbLabelText.listener == nil)
        XCTAssert(mixerCellViewModel.widthSliderThumbLabelText.listener == nil)
        XCTAssert(mixerCellViewModel.isRecordArmButtonEnabled.listener == nil)
        XCTAssert(mixerCellViewModel.recordMonitorButtonState.listener == nil)
        XCTAssert(mixerCellViewModel.isRecordArmButtonHidden.listener == nil)
        XCTAssert(mixerCellViewModel.isRecordMonitorButtonHidden.listener == nil)
        XCTAssert(mixerCellViewModel.isMuteButtonEnabled.listener == nil)
        XCTAssert(mixerCellViewModel.isSoloButtonEnabled.listener == nil)
        XCTAssert(mixerCellViewModel.isFXButtonEnabled.listener == nil)
    }
}
