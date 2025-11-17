
import UIKit
import os.log

class TransportViewController: BaseViewController {
    var viewModel: TransportViewModel!
    
    override func tag() -> String {
        return TransportViewController.Tag
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        positionLabel.alpha = 0.0
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        UIView.animate(withDuration: TransportViewController.PositionLabelFadeInDuration) {
            self.positionLabel.alpha = 1.0
        }
    }
    
    override func bindUI() {
        os_log("%s bindUI", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.positionText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let position = $0
            
            strongSelf.runOnMain {
                strongSelf.positionLabel.text = position
            }
        }
        
        viewModel.isRepeatButtonEnabled.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isRepeatOn = $0
            
            strongSelf.runOnMain {
                if strongSelf.repeatButton.isHighlighted == false {
                    if isRepeatOn {
                        strongSelf.repeatButton.tintColor = .green
                    } else {
                        strongSelf.repeatButton.tintColor = .white
                    }
                }
            }
        }
        
        viewModel.playButtonState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let playButtonState = $0
            
            strongSelf.runOnMain {
                if strongSelf.playButton.isHighlighted == false {
                    switch playButtonState {
                    case .stopped:
                        strongSelf.playButton.tintColor = .white
                    case .playing:
                        strongSelf.playButton.tintColor = .green
                    case .paused:
                        strongSelf.playButton.tintColor = .gray
                    }
                }
            }
        }
            
        viewModel.pauseButtonState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let pauseButtonState = $0
            
            strongSelf.runOnMain {
                if strongSelf.pauseButton.isHighlighted == false {
                    switch pauseButtonState {
                    case .unpaused:
                        strongSelf.pauseButton.tintColor = .white
                    case .paused:
                        strongSelf.pauseButton.tintColor = .gray
                    }
                }
            }
        }
        
        viewModel.recordButtonState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let recordButtonState = $0
            
            strongSelf.runOnMain {
                if strongSelf.recordButton.isHighlighted == false {
                    switch recordButtonState {
                    case .stopped:
                        strongSelf.recordButton.tintColor = .white
                    case .recording:
                        strongSelf.recordButton.tintColor = .red
                    case .paused:
                        strongSelf.recordButton.tintColor = .gray
                    }
                }
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.positionText.listener = nil
        viewModel.isRepeatButtonEnabled.listener = nil
        viewModel.playButtonState.listener = nil
        viewModel.pauseButtonState.listener = nil
        viewModel.recordButtonState.listener = nil
    }
    
    @IBOutlet private weak var undoButton: HighlightButton!
    @IBOutlet private weak var redoButton: HighlightButton!
    @IBOutlet private weak var repeatButton: HighlightButton!
    
    @IBOutlet private weak var positionLabel: UILabel!
    
    @IBOutlet private weak var stopButton: HighlightButton!
    @IBOutlet private weak var playButton: HighlightButton!
    @IBOutlet private weak var pauseButton: HighlightButton!
    
    @IBOutlet private weak var recordButton: HighlightButton!
    
    @IBAction func onUndoButton(sender: UIButton) {
        os_log("%s onUndoButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressUndoButton()
    }
    
    @IBAction func onRedoButton(sender: UIButton) {
        os_log("%s onRedoButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressRedoButton()
    }
    
    @IBAction func onRepeatButton(sender: UIButton) {
        os_log("%s onRepeatButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressToggleRepeatButton()
    }
    
    @IBAction func onStopButton(sender: UIButton) {
        os_log("%s onStopButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressStopButton()
    }
    
    @IBAction func onPlayButton(sender: UIButton) {
        os_log("%s onPlayButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressPlayButton()
    }
    
    @IBAction func onPauseButton(sender: UIButton) {
        os_log("%s onPauseButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressPauseButton()
    }
    
    @IBAction func onRecordButton(sender: UIButton) {
        os_log("%s onRecordButton", log: .blogic, type: .info, TransportViewController.Tag)
        
        viewModel.pressRecordButton()
    }
}

extension TransportViewController {
    class func FromStoryboard(with viewModel: TransportViewModel) -> TransportViewController {
        let transportViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: TransportViewController.Tag) as! TransportViewController
        transportViewController.viewModel = viewModel
        return transportViewController
    }
}

fileprivate extension TransportViewController {
    static let Tag = "TransportViewController"
    
    private static let PositionLabelFadeInDuration = 0.25
}
