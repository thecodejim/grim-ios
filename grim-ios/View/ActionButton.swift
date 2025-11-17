
import UIKit
import os.log

class ActionButton: UIButton {
    var viewModel: ActionButtonViewModel! {
        didSet {
            bindUI()
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        backgroundColor = .darkGray
        layer.borderColor = UIColor.darkGray.cgColor
        setTitleColor(.black, for: .highlighted)
        deleteButton.setTitleColor(.black, for: .normal)
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        
        let delay = ActionButton.TouchesEndedDelay
        
        runOnMain(after: delay) {
            self.backgroundColor = .clear
            self.layer.borderColor = UIColor.white.cgColor
            self.setTitleColor(.white, for: .highlighted)
            self.deleteButton.setTitleColor(.white, for: .normal)
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.addTarget(self, action: .onTouchUpInside, for: .touchUpInside)
        
        setupDeleteButton()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    deinit {
        os_log("%s deinit", log: .viewCycle, type: .info, ActionButton.Tag)
        
        unbindUI()
    }
    
    @objc func onTouchUpInside(sender: UIButton!) {
        os_log("%s onTouchUpInside", log: .blogic, type: .info, ActionButton.Tag)
        
        viewModel.tapButton()
    }
    
    @objc func onTapDeleteButton(sender: UIButton!) {
        os_log("%s onTapDeleteButton", log: .blogic, type: .info, ActionButton.Tag)
        
        viewModel.tapDeleteButton()
    }
    
    private var deleteButton = UIButton()
    
    private func setupDeleteButton() {
        deleteButton.translatesAutoresizingMaskIntoConstraints = false
        deleteButton.backgroundColor = .clear
        deleteButton.setTitleColor(.white, for: .normal)
        deleteButton.titleLabel?.lineBreakMode = .byTruncatingTail
        deleteButton.titleLabel?.numberOfLines = 1
        deleteButton.titleLabel?.textAlignment = .center
        
        var fontSize: CGFloat
        var padding: CGFloat
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            fontSize = ActionButton.DeleteButtonFontSize_iPad
            padding = ActionButton.DeleteButtonPadding_iPad
        } else {
            fontSize = ActionButton.DeleteButtonFontSize_iPhone
            padding = ActionButton.DeleteButtonPadding_iPhone
        }
        
        deleteButton.titleLabel?.font = UIFont.init(name: "HelveticaNeue", size: fontSize)
        
        deleteButton.setTitle("X", for: .normal)
        
        deleteButton.addTarget(self, action: .onTapDeleteButton, for: .touchUpInside)
        
        addSubview(deleteButton)
        
        var buttonSize: CGFloat
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            buttonSize = ActionButton.DeleteButtonSize_iPad
        } else {
            buttonSize = ActionButton.DeleteButtonSize_iPhone
        }
        
        NSLayoutConstraint.activate([
            deleteButton.topAnchor.constraint(equalTo:topAnchor, constant: -padding),
            deleteButton.trailingAnchor.constraint(equalTo:trailingAnchor, constant: padding),
            deleteButton.widthAnchor.constraint(equalToConstant: buttonSize),
            deleteButton.heightAnchor.constraint(equalToConstant: buttonSize)
        ])
    }
    
    private func bindUI() {
        viewModel.actionNameText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let actionNameText = $0
            
            strongSelf.runOnMain {
                strongSelf.setTitle(actionNameText, for: .normal)
            }
        }
        
        viewModel.isDeleteButtonHidden.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isDeleteButtonHidden = $0
            
            strongSelf.runOnMain {
                strongSelf.deleteButton.isHidden = isDeleteButtonHidden
                strongSelf.deleteButton.isEnabled = !isDeleteButtonHidden
            }
        }

        viewModel.isButtonEnabled.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isButtonEnabled = $0
            
            strongSelf.runOnMain {
                if strongSelf.state != .highlighted {
                    if isButtonEnabled {
                        strongSelf.tintColor = .green
                        strongSelf.setTitleColor(.green, for: .normal)
                        strongSelf.layer.borderColor = UIColor.green.cgColor
                        strongSelf.deleteButton.setTitleColor(.green, for: .normal)
                    } else {
                        strongSelf.tintColor = .white
                        strongSelf.setTitleColor(.white, for: .normal)
                        strongSelf.layer.borderColor = UIColor.white.cgColor
                        strongSelf.deleteButton.setTitleColor(.white, for: .normal)
                    }
                }
            }
        }
    }
    
    private func unbindUI() {
        viewModel.actionNameText.listener = nil
        viewModel.isDeleteButtonHidden.listener = nil
        viewModel.isButtonEnabled.listener = nil
    }
}

fileprivate extension ActionButton {
    private static let Tag = "ActionButton"
    
    private static let DeleteButtonSize_iPhone = CGFloat(44.0)
    private static let DeleteButtonSize_iPad = CGFloat(76.0)
    
    private static let DeleteButtonFontSize_iPhone = CGFloat(16.0)
    private static let DeleteButtonFontSize_iPad = CGFloat(24.0)
    
    private static let DeleteButtonPadding_iPhone = CGFloat(8.0)
    private static let DeleteButtonPadding_iPad = CGFloat(12.0)
    
    private static let TouchesEndedDelay: TimeInterval = 0.2
}

fileprivate extension Selector {
    static let onTouchUpInside = #selector(ActionButton.onTouchUpInside(sender:))
    static let onTapDeleteButton = #selector(ActionButton.onTapDeleteButton(sender:))
}
