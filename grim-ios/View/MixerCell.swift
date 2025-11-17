
import UIKit
import os.log

class MixerCell: UITableViewCell {
    var viewModel: MixerCellViewModel! {
        didSet {
            bindUI()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        contentView.alpha = 0.0
        
        volumeSlider.thumbTextLabel.font = UIFont(name: "HelveticaNeue", size: 16.0)
        panSlider.thumbTextLabel.font = UIFont(name: "HelveticaNeue", size: 16.0)
        widthSlider.thumbTextLabel.font = UIFont(name: "HelveticaNeue", size: 16.0)
        
        volumeSlider.thumbTextLabel.text = "V"
        meterView.isHorizontal = true
        addTapGestureRecognizersToSliders()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        contentView.alpha = 0.0
    }
    
    deinit {
        os_log("%s deinit", log: .viewCycle, type: .info, MixerCell.Tag)
        
        unbindUI()
    }
    
    private var isChangingVolume = false
    private var isChangingPan = false
    private var isChangingWidth = false
    
    private func addTapGestureRecognizersToSliders() {
        let volumeSingleTapGestureRecognizer = UITapGestureRecognizer(target: self, action: .volumeSliderSingleTapped)
        volumeSingleTapGestureRecognizer.numberOfTapsRequired = 1
        
        let volumeSingleDoubleGestureRecognizer = UITapGestureRecognizer(target: self, action: .volumeSliderDoubleTapped)
        volumeSingleDoubleGestureRecognizer.numberOfTapsRequired = 2
        volumeSingleTapGestureRecognizer.require(toFail: volumeSingleDoubleGestureRecognizer)
        
        volumeSlider.addGestureRecognizer(volumeSingleTapGestureRecognizer)
        volumeSlider.addGestureRecognizer(volumeSingleDoubleGestureRecognizer)

        let panSingleTapGestureRecognizer = UITapGestureRecognizer(target: self, action: .panSliderSingleTapped)
        panSingleTapGestureRecognizer.numberOfTapsRequired = 1
        
        let panSingleDoubleGestureRecognizer = UITapGestureRecognizer(target: self, action: .panSliderDoubleTapped)
        panSingleDoubleGestureRecognizer.numberOfTapsRequired = 2
        panSingleTapGestureRecognizer.require(toFail: panSingleDoubleGestureRecognizer)
        
        panSlider.addGestureRecognizer(panSingleTapGestureRecognizer)
        panSlider.addGestureRecognizer(panSingleDoubleGestureRecognizer)

        let widthSingleTapGestureRecognizer = UITapGestureRecognizer(target: self, action: .widthSliderSingleTapped)
        widthSingleTapGestureRecognizer.numberOfTapsRequired = 1
        
        let widthSingleDoubleGestureRecognizer = UITapGestureRecognizer(target: self, action: .widthSliderDoubleTapped)
        widthSingleDoubleGestureRecognizer.numberOfTapsRequired = 2
        widthSingleTapGestureRecognizer.require(toFail: widthSingleDoubleGestureRecognizer)
        
        widthSlider.addGestureRecognizer(widthSingleTapGestureRecognizer)
        widthSlider.addGestureRecognizer(widthSingleDoubleGestureRecognizer)
    }
    
    @objc func volumeSliderSingleTapped(gestureRecognizer: UIGestureRecognizer) {
        if !didTapThumb(on: volumeSlider, with: gestureRecognizer) {
            os_log("%s volumeSliderSingleTapped", log: .blogic, type: .info, MixerCell.Tag)
            
            viewModel.tapCell()
        }
    }
    
    @objc func volumeSliderDoubleTapped(gestureRecognizer: UIGestureRecognizer) {
        if didTapThumb(on: volumeSlider, with: gestureRecognizer) {
            os_log("%s volumeSliderDoubleTapped", log: .blogic, type: .info, MixerCell.Tag)

            viewModel.doubleTapVolumeSliderThumb()
        }
    }
    
    @objc func panSliderSingleTapped(gestureRecognizer: UIGestureRecognizer) {
        if !didTapThumb(on: panSlider, with: gestureRecognizer) {
            os_log("%s panSliderSingleTapped", log: .blogic, type: .info, MixerCell.Tag)
            
            viewModel.tapCell()
        }
    }
    
    @objc func panSliderDoubleTapped(gestureRecognizer: UIGestureRecognizer) {
        if didTapThumb(on: panSlider, with: gestureRecognizer) {
            os_log("%s panSliderDoubleTapped", log: .blogic, type: .info, MixerCell.Tag)
            
            viewModel.doubleTapPanSliderThumb()
        }
    }
    
    @objc func widthSliderSingleTapped(gestureRecognizer: UIGestureRecognizer) {
        if !didTapThumb(on: widthSlider, with: gestureRecognizer) {
            os_log("%s widthSliderSingleTapped", log: .blogic, type: .info, MixerCell.Tag)
            
            viewModel.tapCell()
        }
    }
    
    @objc func widthSliderDoubleTapped(gestureRecognizer: UIGestureRecognizer) {
        if didTapThumb(on: widthSlider, with: gestureRecognizer) {
            os_log("%s widthSliderDoubleTapped", log: .blogic, type: .info, MixerCell.Tag)
            
            viewModel.doubleTapWidthSliderThumb()
        }
    }
    
    private func didTapThumb(on slider: UISlider, with gestureRecognizer: UIGestureRecognizer) -> Bool {
        let pointTapped: CGPoint = gestureRecognizer.location(in: slider)
        let trackRect = slider.trackRect(forBounds: slider.bounds)
        let thumbRect = slider.thumbRect(forBounds: slider.bounds, trackRect: trackRect, value: slider.value)
        
        return thumbRect.contains(pointTapped)
    }
    
    private func bindUI() {
        viewModel.viewState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let viewState = $0
            
            strongSelf.runOnMain {
                strongSelf.showSubview(for: viewState)
            }
        }
        
        viewModel.colorHexString.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let colorHexString = $0
            
            strongSelf.runOnMain {
                let trackColor = UIColor(reaperHex: colorHexString)
                
                strongSelf.meterView.meterTintColor = trackColor ?? .green
            }
        }
        
        viewModel.trackNumberText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let trackNumberText = $0

            strongSelf.runOnMain {
                strongSelf.trackNumberLabel.text = trackNumberText
            }
        }

        viewModel.trackNameText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let trackNameText = $0

            strongSelf.runOnMain {
                strongSelf.trackNameLabel.text = trackNameText
            }
        }

        viewModel.isTrackFolderIconHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isTrackFolderIconHidden = $0

            strongSelf.runOnMain {
                strongSelf.trackFolderImageView.isHidden = isTrackFolderIconHidden
            }
        }

        viewModel.lastMeterPeak.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let lastMeterPeak = $0
            
            strongSelf.runOnMain {
                strongSelf.lastMeterPeakLabel.text = "\(lastMeterPeak)"
            }
        }

        viewModel.lastMeterPos.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let lastMeterPos = $0
            
            strongSelf.runOnMain {
                strongSelf.meterView.level = CGFloat(lastMeterPos)
            }
        }

        viewModel.isLastMeterPeakInTheRed.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isLastMeterPeakInTheRed = $0

            strongSelf.runOnMain {
                if isLastMeterPeakInTheRed {
                    strongSelf.lastMeterPeakLabel.textColor = .red
                } else {
                    strongSelf.lastMeterPeakLabel.textColor = .white
                }
            }
        }

        viewModel.volumeSliderUnitIntervalValue.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            guard strongSelf.isChangingVolume == false else {
                return
            }
            
            let volumeSliderUnitIntervalValue = $0

            strongSelf.runOnMain {
                strongSelf.volumeSlider.value = volumeSliderUnitIntervalValue
            }
        }

        viewModel.panSliderIntervalValue.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            guard strongSelf.isChangingPan == false else {
                return
            }
            
            let panSliderIntervalValue = $0

            strongSelf.runOnMain {
                strongSelf.panSlider.value = panSliderIntervalValue
            }
        }

        viewModel.widthSliderIntervalValue.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            guard strongSelf.isChangingWidth == false else {
                return
            }
            
            let widthSliderIntervalValue = $0

            strongSelf.runOnMain {
                strongSelf.widthSlider.value = widthSliderIntervalValue
            }
        }
        
        viewModel.isWidthSliderHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isWidthSliderHidden = $0
            
            strongSelf.runOnMain {
                if isWidthSliderHidden {
                    strongSelf.widthSlider.isHidden = true
                    strongSelf.panSliderTopConstraint.constant = MixerCell.PanSliderTop_NoWidthSlider
                } else {
                    strongSelf.widthSlider.isHidden = false
                    strongSelf.panSliderTopConstraint.constant = MixerCell.PanSliderTop_WithWidthSlider
                }
            }
        }
        
        viewModel.panSliderThumbLabelText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let panSliderThumbLabelText = $0
            
            strongSelf.runOnMain {
                strongSelf.panSlider.thumbTextLabel.text = panSliderThumbLabelText
            }
        }
        
        viewModel.widthSliderThumbLabelText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let widthSliderThumbLabelText = $0
            
            strongSelf.runOnMain {
                strongSelf.widthSlider.thumbTextLabel.text = widthSliderThumbLabelText
            }
        }

        viewModel.isRecordArmButtonEnabled.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isRecordArmButtonEnabled = $0
            
            strongSelf.runOnMain {
                if strongSelf.recordButton.isHighlighted == false {
                    if isRecordArmButtonEnabled {
                        strongSelf.recordButton.tintColor = .red
                    } else {
                        strongSelf.recordButton.tintColor = .white
                    }
                }
            }
        }

        viewModel.recordMonitorButtonState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let recordMonitorButtonState = $0

            strongSelf.runOnMain {
                if strongSelf.recordMonitorButton.isHighlighted == false {
                    switch recordMonitorButtonState {
                    case .off:
                        strongSelf.recordMonitorButton.tintColor = .white
                    case .on:
                        strongSelf.recordMonitorButton.tintColor = .green
                    case .auto:
                        strongSelf.recordMonitorButton.tintColor = .orange
                    }
                }
            }
        }

        viewModel.isRecordArmButtonHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isRecordArmButtonHidden = $0

            strongSelf.runOnMain {
                if strongSelf.recordButton.isHighlighted == false {
                    strongSelf.recordButton.isHidden = isRecordArmButtonHidden
                }
            }
        }

        viewModel.isRecordMonitorButtonHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isRecordMonitorButtonHidden = $0
            
            strongSelf.runOnMain {
                if strongSelf.recordMonitorButton.isHighlighted == false {
                    strongSelf.recordMonitorButton.isHidden = isRecordMonitorButtonHidden
                }
            }
        }

        viewModel.isMuteButtonEnabled.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isMuteButtonEnabled = $0

            strongSelf.runOnMain {
                if strongSelf.muteButton1.isHighlighted == false && strongSelf.muteButton2.isHighlighted == false {
                    if isMuteButtonEnabled {
                        strongSelf.muteButton1.tintColor = .red
                        strongSelf.muteButton2.tintColor = .red
                    } else {
                        strongSelf.muteButton1.tintColor = .white
                        strongSelf.muteButton2.tintColor = .white
                    }
                }
            }
        }

        viewModel.isSoloButtonEnabled.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isSoloButtonEnabled = $0

            strongSelf.runOnMain {
                if strongSelf.soloButton1.isHighlighted == false && strongSelf.soloButton1.isHighlighted == false {
                    if isSoloButtonEnabled {
                        strongSelf.soloButton1.tintColor = .yellow
                        strongSelf.soloButton2.tintColor = .yellow
                    } else {
                        strongSelf.soloButton1.tintColor = .white
                        strongSelf.soloButton2.tintColor = .white
                    }
                }
            }
        }

        viewModel.isFXButtonEnabled.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isFXButtonEnabled = $0
            
            strongSelf.runOnMain {
                if strongSelf.fxButton.isHighlighted == false {
                    if isFXButtonEnabled {
                        strongSelf.fxButton.tintColor = .green
                    } else {
                        strongSelf.fxButton.tintColor = .white
                    }
                }
            }
        }
    }
    
    private func unbindUI() {        
        viewModel.viewState.listener = nil
        viewModel.colorHexString.listener = nil
        viewModel.trackNumberText.listener = nil
        viewModel.trackNameText.listener = nil
        viewModel.isTrackFolderIconHidden.listener = nil
        viewModel.lastMeterPeak.listener = nil
        viewModel.lastMeterPos.listener = nil
        viewModel.isLastMeterPeakInTheRed.listener = nil
        viewModel.volumeSliderUnitIntervalValue.listener = nil
        viewModel.panSliderIntervalValue.listener = nil
        viewModel.widthSliderIntervalValue.listener = nil
        viewModel.isWidthSliderHidden.listener = nil
        viewModel.panSliderThumbLabelText.listener = nil
        viewModel.widthSliderThumbLabelText.listener = nil
        viewModel.isRecordArmButtonEnabled.listener = nil
        viewModel.recordMonitorButtonState.listener = nil
        viewModel.isRecordArmButtonHidden.listener = nil
        viewModel.isRecordMonitorButtonHidden.listener = nil
        viewModel.isMuteButtonEnabled.listener = nil
        viewModel.isSoloButtonEnabled.listener = nil
        viewModel.isFXButtonEnabled.listener = nil
    }
    
    private func showSubview(for viewState: MixerCellViewModel.ViewState) {
        subView1.isHidden = true
        subView2.isHidden = true
        subView3.isHidden = true
        
        switch viewState {
        case .view1:
            subView1.isHidden = false
        case .view2:
            subView2.isHidden = false
        case .view3:
            subView3.isHidden = false
        }
    }
    
    @IBOutlet weak var subView1: UIView!
    @IBOutlet weak var subView2: UIView!
    @IBOutlet weak var subView3: UIView!
    
    @IBOutlet weak var trackNumberLabel: UILabel!
    @IBOutlet weak var trackNameLabel: UILabel!

    @IBOutlet weak var trackFolderImageView: UIImageView!
    @IBOutlet weak var lastMeterPeakLabel: UILabel!

    @IBOutlet weak var meterView: MeterView!
    
    @IBOutlet weak var volumeSlider: ThumbTextSlider!
    @IBOutlet weak var panSlider: ThumbTextSlider!
    @IBOutlet weak var widthSlider: ThumbTextSlider!
    
    @IBOutlet weak var panSliderTopConstraint: NSLayoutConstraint!

    @IBOutlet weak var recordButton: HighlightButton!
    @IBOutlet weak var recordMonitorButton: HighlightButton!
    @IBOutlet weak var muteButton1: HighlightButton!
    @IBOutlet weak var muteButton2: HighlightButton!
    @IBOutlet weak var soloButton1: HighlightButton!
    @IBOutlet weak var soloButton2: HighlightButton!
    @IBOutlet weak var fxButton: HighlightButton!
    
    @IBAction func volumeSliderOnTouchDown(sender: UISlider) {
        os_log("%s volumeSliderOnTouchDown", log: .blogic, type: .info, MixerCell.Tag)
        
        isChangingVolume = true
    }
    
    @IBAction func volumeSliderOnTouchUp(sender: UISlider) {
        os_log("%s volumeSliderOnTouchUp", log: .blogic, type: .info, MixerCell.Tag)
        
        let unitIntervalValue = sender.value
        
        viewModel.setTrackVolume(with: unitIntervalValue)
        
        let delay = MixerCell.SliderEnableDelay
        
        runOnMain(after: delay) {
            self.isChangingVolume = false
        }
    }
    
    @IBAction func panSliderOnTouchDown(sender: UISlider) {
        os_log("%s panSliderOnTouchDown", log: .blogic, type: .info, MixerCell.Tag)
        
        isChangingPan = true
    }
    
    @IBAction func panSliderOnTouchUp(sender: UISlider) {
        os_log("%s panSliderOnTouchUp", log: .blogic, type: .info, MixerCell.Tag)
        
        let intervalValue = sender.value
        
        viewModel.setTrackPan(with: intervalValue)
        
        let delay = MixerCell.SliderEnableDelay
        
        runOnMain(after: delay) {
            self.isChangingPan = false
        }
    }
    
    @IBAction func widthSliderOnTouchDown(sender: UISlider) {
        os_log("%s widthSliderOnTouchDown", log: .blogic, type: .info, MixerCell.Tag)
        
        isChangingWidth = true
    }
    
    @IBAction func widthSliderOnTouchUp(sender: UISlider) {
        os_log("%s widthSliderOnTouchUp", log: .blogic, type: .info, MixerCell.Tag)
        
        let intervalValue = sender.value
        
        viewModel.setTrackWidth(with: intervalValue)
        
        let delay = MixerCell.SliderEnableDelay
        
        runOnMain(after: delay) {
            self.isChangingWidth = false
        }
    }
    
    @IBAction func onRecordButton(sender: UIButton) {
        os_log("%s onRecordButton", log: .blogic, type: .info, MixerCell.Tag)
        
        viewModel.pressRecordButton()
    }
    
    @IBAction func onRecordMonitorButton(sender: UIButton) {
        os_log("%s onRecordMonitorButton", log: .blogic, type: .info, MixerCell.Tag)
        
        viewModel.pressRecordMonitor()
    }
    
    @IBAction func onMuteButton(sender: UIButton) {
        os_log("%s onMuteButton", log: .blogic, type: .info, MixerCell.Tag)
        
        viewModel.pressMuteButton()
    }
    
    @IBAction func onSoloButton(sender: UIButton) {
        os_log("%s onSoloButton", log: .blogic, type: .info, MixerCell.Tag)
        
        viewModel.pressSoloButton()
    }
    
    @IBAction func onFXButton(sender: UIButton) {
        os_log("%s onFXButton", log: .blogic, type: .info, MixerCell.Tag)
        
        viewModel.pressFXButton()
    }
    
    @IBAction func onLastMeterPeakResetButton(sender: UIButton) {
        os_log("%s onLastMeterPeakResetButton", log: .blogic, type: .info, MixerCell.Tag)
        
        viewModel.pressLastMeterPeakResetButton()
    }
}

fileprivate extension MixerCell {
    private static let Tag = "MixerCell"
    
    private static let SliderEnableDelay = 0.1
    
    private static let PanSliderTop_NoWidthSlider: CGFloat = 29.0
    private static let PanSliderTop_WithWidthSlider: CGFloat = 12.0
}

fileprivate extension Selector {
    static let volumeSliderSingleTapped = #selector(MixerCell.volumeSliderSingleTapped(gestureRecognizer:))
    static let volumeSliderDoubleTapped = #selector(MixerCell.volumeSliderDoubleTapped(gestureRecognizer:))
    static let panSliderSingleTapped    = #selector(MixerCell.panSliderSingleTapped(gestureRecognizer:))
    static let panSliderDoubleTapped    = #selector(MixerCell.panSliderDoubleTapped(gestureRecognizer:))
    static let widthSliderSingleTapped  = #selector(MixerCell.widthSliderSingleTapped(gestureRecognizer:))
    static let widthSliderDoubleTapped  = #selector(MixerCell.widthSliderDoubleTapped(gestureRecognizer:))
}
