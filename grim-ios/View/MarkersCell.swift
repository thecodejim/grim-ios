
import UIKit
import os.log

class MarkersCell: UITableViewCell {
    var viewModel: MarkersCellViewModel! {
        didSet {
            bindUI()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        contentView.alpha = 0.0
        
        colorView.layer.cornerRadius = colorView.frame.height / 2
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        contentView.alpha = 0.0
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        if selected {
            contentView.backgroundColor = .darkGray
        } else {
            let delay = MarkersCell.SelectedEndedDelay

            runOnMain(after: delay) {
                self.contentView.backgroundColor = .clear
            }
        }
    }
    
    deinit {
        os_log("%s deinit", log: .viewCycle, type: .info, MarkersCell.Tag)
        
        unbindUI()
    }
    
    private func bindUI() {
        viewModel.colorHexString.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let colorHexString = $0
            
            strongSelf.runOnMain {
                if let color = UIColor(reaperHex: colorHexString) {
                    if let isLight = color.isLight(), isLight == true {
                        strongSelf.idLabel.textColor = .black
                    } else {
                        strongSelf.idLabel.textColor = .white
                    }
                    
                    strongSelf.colorView.backgroundColor = color
                } else {
                    strongSelf.colorView.backgroundColor = .clear
                    strongSelf.idLabel.textColor = .white
                }
            }
        }
        
        viewModel.idText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let idText = $0
            
            strongSelf.runOnMain {
                strongSelf.idLabel.text = idText
            }
        }
        
        viewModel.nameText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let nameText = $0
            
            strongSelf.runOnMain {
                strongSelf.nameLabel.text = nameText
            }
        }
        
        viewModel.startPositionText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let startPositionText = $0
            
            strongSelf.runOnMain {
                strongSelf.startPositionLabel.text = startPositionText
            }
        }
    }
    
    private func unbindUI() {
        viewModel.colorHexString.listener = nil
        viewModel.idText.listener = nil
        viewModel.nameText.listener = nil
        viewModel.startPositionText.listener = nil
    }
    
    @IBOutlet weak var colorView: UIView!
    @IBOutlet weak var idLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var startPositionLabel: UILabel!
}

fileprivate extension MarkersCell {
    private static let Tag = "MarkersCell"
    
    private static let SelectedEndedDelay: TimeInterval = 0.2
}
