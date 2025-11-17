
import UIKit
import os.log

class ConnectionViewController: BaseViewController {
    var viewModel: ConnectionViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        hostTextField.addTarget(self, action: .hostTextFieldDidChange, for: .editingChanged)
        
        hostTextField.delegate = self
        
        let demoModeButtonBackground = UIImage.from(color: .clear)
        let demoModeButtonHighlightedBackground = UIImage.from(color: .lightGray)
        
        demoModeButton.setTitleColor(.white, for: .normal)
        demoModeButton.setTitleColor(.darkGray, for: .highlighted)
        
        demoModeButton.setBackgroundImage(demoModeButtonBackground, for: .normal)
        demoModeButton.setBackgroundImage(demoModeButtonHighlightedBackground, for: .highlighted)
        
        demoModeButton.layer.cornerRadius = 10
        demoModeButton.clipsToBounds = true
        
        let cancelDemoModeButtonBackground = UIImage.from(color: .clear)
        let cancelDemoModeButtonHighlightedBackground = UIImage.from(color: .lightGray)
        
        cancelDemoModeButton.setTitleColor(.white, for: .normal)
        cancelDemoModeButton.setTitleColor(.darkGray, for: .highlighted)
        
        cancelDemoModeButton.setBackgroundImage(cancelDemoModeButtonBackground, for: .normal)
        cancelDemoModeButton.setBackgroundImage(cancelDemoModeButtonHighlightedBackground, for: .highlighted)
        
        cancelDemoModeButton.layer.cornerRadius = 10
        cancelDemoModeButton.clipsToBounds = true
    }
    
    override func tag() -> String {
        return ConnectionViewController.Tag
    }
    
    override func bindUI() {
        os_log("%s bindUI", log: .blogic, type: .info, ConnectionViewController.Tag)
        
        viewModel.wifiIconStatus.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let wifiIconStatus = $0
            
            strongSelf.runOnMain {
                switch wifiIconStatus {
                case .noGo:
                    strongSelf.wifiStatusIcon.image = UIImage(systemName: "x.circle")
                    strongSelf.wifiStatusIcon.tintColor = .red
                case .go:
                    strongSelf.wifiStatusIcon.image = UIImage(systemName: "checkmark.circle")
                    strongSelf.wifiStatusIcon.tintColor = .green
                case .demo:
                    strongSelf.wifiStatusIcon.image = UIImage(systemName: "exclamationmark.circle")
                    strongSelf.wifiStatusIcon.tintColor = .orange
                }
            }
        }
        
        viewModel.hostIconStatus.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let hostIconStatus = $0
            
            strongSelf.runOnMain {
                switch hostIconStatus {
                case .noGo:
                    strongSelf.hostStatusIcon.image = UIImage(systemName: "x.circle")
                    strongSelf.hostStatusIcon.tintColor = .red
                case .go:
                    strongSelf.hostStatusIcon.image = UIImage(systemName: "checkmark.circle")
                    strongSelf.hostStatusIcon.tintColor = .green
                case .demo:
                    strongSelf.hostStatusIcon.image = UIImage(systemName: "exclamationmark.circle")
                    strongSelf.hostStatusIcon.tintColor = .orange
                }
            }
        }
        
        viewModel.connectionIconStatus.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let connectionIconStatus = $0
            
            strongSelf.runOnMain {
                switch connectionIconStatus {
                case .noGo:
                    strongSelf.connectionStatusIcon.image = UIImage(systemName: "x.circle")
                    strongSelf.connectionStatusIcon.tintColor = .red
                case .go:
                    strongSelf.connectionStatusIcon.image = UIImage(systemName: "checkmark.circle")
                    strongSelf.connectionStatusIcon.tintColor = .green
                case .demo:
                    strongSelf.connectionStatusIcon.image = UIImage(systemName: "exclamationmark.circle")
                    strongSelf.connectionStatusIcon.tintColor = .orange
                }
            }
        }
        
        viewModel.isDemoModeButtonHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isDemoModeButtonHidden = $0
            
            strongSelf.runOnMain {
                strongSelf.demoModeButton.isHidden = isDemoModeButtonHidden
            }
        }
        
        viewModel.isCancelDemoModeButtonHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isCancelDemoModeButtonHidden = $0
            
            strongSelf.runOnMain {
                strongSelf.cancelDemoModeButton.isHidden = isCancelDemoModeButtonHidden
            }
        }
        
        viewModel.hostTextFieldText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let hostTextFieldText = $0
            
            strongSelf.runOnMain {
                strongSelf.hostTextField.text = hostTextFieldText
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .blogic, type: .info, ConnectionViewController.Tag)
        
        viewModel.wifiIconStatus.listener = nil
        viewModel.hostIconStatus.listener = nil
        viewModel.connectionIconStatus.listener = nil
        viewModel.isDemoModeButtonHidden.listener = nil
        viewModel.isCancelDemoModeButtonHidden.listener = nil
        viewModel.hostTextFieldText.listener = nil
    }
    
    @objc func hostTextFieldDidChange() {
        os_log("%s hostTextFieldDidChange", log: .blogic, type: .info, ConnectionViewController.Tag)
        
        if let host = hostTextField.text {
            viewModel.userDidType(text: host)
        }
    }
    
    @IBOutlet private weak var closeButton: HighlightButton!
    
    @IBOutlet private weak var wifiStatusIcon: UIImageView!
    @IBOutlet private weak var hostStatusIcon: UIImageView!
    @IBOutlet private weak var connectionStatusIcon: UIImageView!
    
    @IBOutlet private weak var wifiStatusLabel: UILabel!
    @IBOutlet private weak var hostStatusLabel: UILabel!
    @IBOutlet private weak var connectionStatusLabel: UILabel!
    
    @IBOutlet private weak var hostTextField: UITextField!
    
    @IBOutlet private weak var demoModeButton: HighlightButton!
    @IBOutlet private weak var cancelDemoModeButton: HighlightButton!
    
    @IBAction func onCloseButton(sender: UIButton) {
        os_log("%s onCloseButton", log: .blogic, type: .info, ConnectionViewController.Tag)
        
        viewModel.pressCloseButton()
    }
    
    @IBAction func onDemoModeButton(sender: UIButton) {
        os_log("%s onDemoModeButton", log: .blogic, type: .info, ConnectionViewController.Tag)
        
        let delay = ConnectionViewController.TapButtonDelay
        
        runOnMain(after: delay) {
            self.viewModel.pressDemoModeButton()
        }
    }
    
    @IBAction func onCancelDemoModeButton(sender: UIButton) {
        os_log("%s onCancelDemoModeButton", log: .blogic, type: .info, ConnectionViewController.Tag)
        
        let delay = ConnectionViewController.TapButtonDelay
        
        runOnMain(after: delay) {
            self.viewModel.pressCancelDemoModeButton()
        }
    }
}

extension ConnectionViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()

        return true
    }
}

fileprivate extension ConnectionViewController {
    private static let Tag = "ConnectionViewController"
    
    private static let TapButtonDelay: TimeInterval = 0.2
}

fileprivate extension Selector {
    static let hostTextFieldDidChange = #selector(ConnectionViewController.hostTextFieldDidChange)
}
