
import UIKit
import os.log

class AddActionViewController: BaseViewController {
    var viewModel: AddActionViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        nameTextField.addTarget(self, action: .nameTextFieldDidChange, for: .editingChanged)
        commandIDTextField.addTarget(self, action: .commandIDTextFieldDidChange, for: .editingChanged)
        
        nameTextField.delegate = self
        commandIDTextField.delegate = self
        
        let saveButtonBackground = UIImage.from(color: .clear)
        let saveButtonHighlightedBackground = UIImage.from(color: .lightGray)
        
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.setTitleColor(.darkGray, for: .highlighted)
        
        saveButton.setBackgroundImage(saveButtonBackground, for: .normal)
        saveButton.setBackgroundImage(saveButtonHighlightedBackground, for: .highlighted)
        
        saveButton.layer.cornerRadius = 10
        saveButton.clipsToBounds = true
    }
    
    override func tag() -> String {
        return AddActionViewController.Tag
    }
    
    override func bindUI() {        
        os_log("%s bindUI", log: .blogic, type: .info, AddActionViewController.Tag)
        
        viewModel.isShowingNoConnectionLabel.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isShowingNoConnectionLabel = $0
            
            strongSelf.runOnMain {
                strongSelf.notConnectedLabel.isHidden = !isShowingNoConnectionLabel
            }
        }
        
        viewModel.textEditingState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let textEditingState = $0
            
            strongSelf.runOnMain {
                switch textEditingState {
                case .noTextEditing:
                    strongSelf.resignFirstResponder()
                case .nameTextEditing:
                    strongSelf.nameTextField.becomeFirstResponder()
                case .commandIDTextEditing:
                    strongSelf.commandIDTextField.becomeFirstResponder()
                }
            }
        }
        
        viewModel.nameTextFieldText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let nameTextFieldText = $0
            
            strongSelf.runOnMain {
                strongSelf.nameTextField.text = nameTextFieldText
            }
        }
    
        viewModel.commandIDTextFieldText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let commandIDTextFieldText = $0
            
            strongSelf.runOnMain {
                strongSelf.commandIDTextField.text = commandIDTextFieldText
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .blogic, type: .info, AddActionViewController.Tag)
        
        viewModel.isShowingNoConnectionLabel.listener = nil
        viewModel.textEditingState.listener = nil
        viewModel.nameTextFieldText.listener = nil
        viewModel.commandIDTextFieldText.listener = nil
    }
    
    @objc func nameTextFieldDidChange() {
        viewModel.nameTextFieldText.value = nameTextField.text ?? ""
    }
    
    @objc func commandIDTextFieldDidChange() {
        viewModel.commandIDTextFieldText.value = commandIDTextField.text ?? ""
    }
    
    @IBOutlet private weak var notConnectedLabel: UILabel!
    
    @IBOutlet private weak var closeButton: HighlightButton!
    
    @IBOutlet private weak var nameTextField: UITextField!
    @IBOutlet private weak var commandIDTextField: UITextField!
    
    @IBOutlet private weak var saveButton: HighlightButton!
    
    @IBAction func onCloseButton(sender: UIButton) {
        os_log("%s onCloseButton", log: .blogic, type: .info, AddActionViewController.Tag)
        
        viewModel.pressCloseButton()
    }
    
    @IBAction func onSaveButton(sender: UIButton) {
        os_log("%s onSaveButton", log: .blogic, type: .info, AddActionViewController.Tag)
        
        viewModel.pressSaveButton()
    }
}

extension AddActionViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameTextField {
            commandIDTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
            
            if let commandID = textField.text, !commandID.isEmpty {
                onSaveButton(sender: saveButton)
            }
        }

        return true
    }
}

fileprivate extension AddActionViewController {
    private static let Tag = "AddActionViewController"
}

fileprivate extension Selector {
    static let nameTextFieldDidChange = #selector(AddActionViewController.nameTextFieldDidChange)
    static let commandIDTextFieldDidChange = #selector(AddActionViewController.commandIDTextFieldDidChange)
}
