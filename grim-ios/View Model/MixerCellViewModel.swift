
import Foundation

class MixerCellViewModel {
    enum ViewState: Int {
        case view1 = 0
        case view2
        case view3
    }
    
    enum RecordMonitorButtonState: Int {
        case off = 0
        case on = 128
        case auto = 256
        
        init(with trackFlags: ReaperTrackFlags) {
            let onAndAutoFlags = ReaperTrackFlags.recordMonitoringOn.rawValue + ReaperTrackFlags.recordMonitoringAuto.rawValue
            let stateRawValue = trackFlags.rawValue & onAndAutoFlags
            
            self.init(rawValue: stateRawValue)!
        }
    }
    
    var model: ReaperTrack {
        didSet {
            onDidSetModel()
        }
    }
    
    typealias TrackNumberInClosure = (Int)->()
    typealias TrackNumberAndValueInClosure = (Int, Float)->()
    typealias VoidClosure = ()->()
    
    var onPressRecordArmButton: TrackNumberInClosure?
    var onPressRecordMonitorButton: TrackNumberInClosure?
    var onPressMuteButton: TrackNumberInClosure?
    var onPressSoloButton: TrackNumberInClosure?
    var onPressFXButton: TrackNumberInClosure?
    
    var onSetTrackVolume: TrackNumberAndValueInClosure?
    var onSetTrackPan: TrackNumberAndValueInClosure?
    var onSetTrackWidth: TrackNumberAndValueInClosure?
    
    var onPressLastMeterPeakResetButton: VoidClosure?
    
    var onDoubleTapVolumeSliderThumb: TrackNumberInClosure?
    var onDoubleTapPanSliderThumb: TrackNumberInClosure?
    var onDoubleTapWidthSliderThumb: TrackNumberInClosure?
    
    var viewState = Dynamic<ViewState>(.view1)
    
    var colorHexString = Dynamic("")
    
    var trackNumberText = Dynamic("")
    var trackNameText = Dynamic("")
    var isTrackFolderIconHidden = Dynamic(false)
    
    var lastMeterPeak = Dynamic(0.0)
    var lastMeterPos = Dynamic(0.0)
    var isLastMeterPeakInTheRed = Dynamic(false)
    
    var volumeSliderUnitIntervalValue = Dynamic<Float>(0.0)
    var panSliderIntervalValue = Dynamic<Float>(0.0)
    var widthSliderIntervalValue = Dynamic<Float>(0.0)
    
    var isWidthSliderHidden = Dynamic(true)
    
    var panSliderThumbLabelText = Dynamic("P")
    var widthSliderThumbLabelText = Dynamic("W")
    
    var isRecordArmButtonEnabled = Dynamic(false)
    var recordMonitorButtonState = Dynamic(RecordMonitorButtonState.off)
    var isRecordArmButtonHidden = Dynamic(false)
    var isRecordMonitorButtonHidden = Dynamic(false)
    var isMuteButtonEnabled = Dynamic(false)
    var isSoloButtonEnabled = Dynamic(false)
    var isFXButtonEnabled = Dynamic(false)
    
    func tapCell() {
        nextView()
    }
    
    func pressRecordButton() {
        if let onPressRecordArmButton = onPressRecordArmButton {
            onPressRecordArmButton(trackNumber)
        }
    }
    
    func pressRecordMonitor() {
        if let onPressRecordMonitorButton = onPressRecordMonitorButton {
            onPressRecordMonitorButton(trackNumber)
        }
    }
    
    func pressMuteButton() {
        if let onPressMuteButton = onPressMuteButton {
            onPressMuteButton(trackNumber)
        }
    }
    
    func pressSoloButton() {
        if let onPressSoloButton = onPressSoloButton {
            onPressSoloButton(trackNumber)
        }
    }
    
    func pressFXButton() {
        if let onPressFXButton = onPressFXButton {
            onPressFXButton(trackNumber)
        }
    }
    
    func setTrackVolume(with unitIntervalValue: Float) {
        let volume = ReaperTrack.VolumeFor(unitIntervalValue)
        
        if let onSetTrackVolume = onSetTrackVolume {
            onSetTrackVolume(trackNumber, volume)
        }
    }
    
    func setTrackPan(with intervalValue: Float) {
        let pan = intervalValue
        
        if let onSetTrackPan = onSetTrackPan {
            onSetTrackPan(trackNumber, pan)
        }
    }
    
    func setTrackWidth(with intervalValue: Float) {
        let width = intervalValue
        
        if let onSetTrackWidth = onSetTrackWidth {
            onSetTrackWidth(trackNumber, width)
        }
    }
    
    func pressLastMeterPeakResetButton() {
        if let onPressLastMeterPeakResetButton = onPressLastMeterPeakResetButton {
            onPressLastMeterPeakResetButton()
        }
    }
    
    func doubleTapVolumeSliderThumb() {
        if let onDoubleTapVolumeSliderThumb = onDoubleTapVolumeSliderThumb {
            onDoubleTapVolumeSliderThumb(trackNumber)
        }
    }
    
    func doubleTapPanSliderThumb() {
        if let onDoubleTapPanSliderThumb = onDoubleTapPanSliderThumb {
            onDoubleTapPanSliderThumb(trackNumber)
        }
    }
    
    func doubleTapWidthSliderThumb() {
        if let onDoubleTapWidthSliderThumb = onDoubleTapWidthSliderThumb {
            onDoubleTapWidthSliderThumb(trackNumber)
        }
    }
    
    func unbindAll() {
        viewState.listener = nil
        colorHexString.listener = nil
        trackNumberText.listener = nil
        trackNameText.listener = nil
        isTrackFolderIconHidden.listener = nil
        lastMeterPeak.listener = nil
        lastMeterPos.listener = nil
        isLastMeterPeakInTheRed.listener = nil
        volumeSliderUnitIntervalValue.listener = nil
        panSliderIntervalValue.listener = nil
        widthSliderIntervalValue.listener = nil
        isWidthSliderHidden.listener = nil
        panSliderThumbLabelText.listener = nil
        widthSliderThumbLabelText.listener = nil
        isRecordArmButtonEnabled.listener = nil
        recordMonitorButtonState.listener = nil
        isRecordArmButtonHidden.listener = nil
        isRecordMonitorButtonHidden.listener = nil
        isMuteButtonEnabled.listener = nil
        isSoloButtonEnabled.listener = nil
        isFXButtonEnabled.listener = nil
    }
    
    init(model: ReaperTrack) {
        self.model = model
        
        onDidSetModel()
    }
    
    private var trackNumber = 0
    
    private func onDidSetModel() {
        colorHexString.value = String(format:"%02X", model.color)
        
        trackNumber = model.trackNumber
        
        trackNumberText.value = trackNumber > 0 ? String(trackNumber) : "M"
        trackNameText.value = model.trackName.count > 0 ? model.trackName : "Track \(trackNumber)"
        isTrackFolderIconHidden.value = !model.trackFlags.contains(.folder)
        
        let reaperDBScale = MixerCellViewModel.ReaperDBScale
        
        let lastMeterPeakScaled = Double(model.lastMeterPeak) / reaperDBScale
        let lastMeterPosScaled = Double(model.lastMeterPos) / reaperDBScale
        
        lastMeterPeak.value = lastMeterPeakScaled
        
        let lastMeterPosScale = MixerCellViewModel.LastMeterPosScale
        
        let lastMeterPosNormalized = (lastMeterPosScaled + lastMeterPosScale) / lastMeterPosScale
        
        lastMeterPos.value = lastMeterPosNormalized >= 0.0 ? lastMeterPosNormalized : 0.0
        
        isLastMeterPeakInTheRed.value = lastMeterPeakScaled > 0
        
        volumeSliderUnitIntervalValue.value = ReaperTrack.UnitIntervalValueFor(model.volume)
        panSliderIntervalValue.value = model.pan
        widthSliderIntervalValue.value = model.widthPan2
        
        isWidthSliderHidden.value = !(model.panMode == .stereoPan || model.panMode == .dualPan)
        
        panSliderThumbLabelText.value = model.panMode == .dualPan ? "L" : "P"
        widthSliderThumbLabelText.value = model.panMode == .dualPan ? "R" : "W"
        
        isRecordArmButtonEnabled.value = model.trackFlags.contains(.recordArmed)
        recordMonitorButtonState.value = RecordMonitorButtonState(with: model.trackFlags)
        
        let isReaperMasterTrack = model.trackNumber == MixerCellViewModel.ReaperMasterTrackIndex
        
        isRecordArmButtonHidden.value = isReaperMasterTrack
        isRecordMonitorButtonHidden.value = isReaperMasterTrack
        
        isMuteButtonEnabled.value = model.trackFlags.contains(.muted)
        isSoloButtonEnabled.value = model.trackFlags.contains(.solo)
        isFXButtonEnabled.value = model.trackFlags.contains(.hasFX)
    }
    
    private func nextView() {
        viewState.value = ViewState(rawValue: (viewState.value.rawValue + 1) % 3)!
    }
}

fileprivate extension MixerCellViewModel {
    private static let ReaperDBScale = 10.0
    private static let LastMeterPosScale = 54.0
    private static let ReaperMasterTrackIndex = 0
}
