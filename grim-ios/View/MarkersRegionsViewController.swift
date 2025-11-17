
import UIKit
import os.log

class MarkersRegionsViewController: BaseViewController {
    var viewModel: MarkersRegionsViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        regionsTableView.layer.borderWidth = 2
        regionsTableView.layer.borderColor = UIColor.white.cgColor
        regionsTableView.layer.cornerRadius = 10
        
        markersTableView.layer.borderWidth = 2
        markersTableView.layer.borderColor = UIColor.white.cgColor
        markersTableView.layer.cornerRadius = 10
    }
    
    override func tag() -> String {
        return MarkersRegionsViewController.Tag
    }
    
    override func bindUI() {
        os_log("%s bindUI", log: .blogic, type: .info, MarkersRegionsViewController.Tag)
        
        viewModel.numberOfRowsInRegionsTableView.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let numberOfRows = $0
            
            strongSelf.runOnMain {
                if numberOfRows != strongSelf.regionsTableView.numberOfRows(inSection: 0) {
                    strongSelf.regionsTableView.reloadData()
                }
            }
        }
        
        viewModel.numberOfRowsInMarkersTableView.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let numberOfRows = $0
            
            strongSelf.runOnMain {
                if numberOfRows != strongSelf.markersTableView.numberOfRows(inSection: 0) {
                    strongSelf.markersTableView.reloadData()
                }
            }
        }
        
        viewModel.isShowingNoRegionsLabel.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isShowingNoRegionsLabel = $0
            
            strongSelf.runOnMain {
                strongSelf.noRegionsLabel.isHidden = !isShowingNoRegionsLabel
            }
        }
        
        viewModel.regionsScrollViewOffset.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let regionsScrollViewOffset = $0
            
            let x = CGFloat(regionsScrollViewOffset.0)
            let y = CGFloat(regionsScrollViewOffset.1)
            
            let offset = CGPoint(x: x, y: y)
            
            strongSelf.runOnMain {
                if strongSelf.regionsTableView.contentOffset != offset {
                    strongSelf.regionsTableView.setContentOffset(offset, animated: false)
                }
            }
        }
        
        viewModel.markersScrollViewOffset.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let markersScrollViewOffset = $0
            
            let x = CGFloat(markersScrollViewOffset.0)
            let y = CGFloat(markersScrollViewOffset.1)

            let offset = CGPoint(x: x, y: y)

            strongSelf.runOnMain {
                if strongSelf.markersTableView.contentOffset != offset {
                    strongSelf.markersTableView.setContentOffset(offset, animated: false)
                }
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .blogic, type: .info, MarkersRegionsViewController.Tag)
        
        viewModel.numberOfRowsInRegionsTableView.listener = nil
        viewModel.numberOfRowsInMarkersTableView.listener = nil
        viewModel.isShowingNoRegionsLabel.listener = nil
        viewModel.regionsScrollViewOffset.listener = nil
        viewModel.markersScrollViewOffset.listener = nil
    }
    
    @IBOutlet weak var regionsTableView: UITableView!
    @IBOutlet weak var markersTableView: UITableView!
    
    @IBOutlet weak var noRegionsLabel: UILabel!
}

extension MarkersRegionsViewController: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.numberOfSectionsInTableView
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == regionsTableView {
            return viewModel.numberOfRowsInRegionsTableView.value
        } else {
            return viewModel.numberOfRowsInMarkersTableView.value
        }
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == regionsTableView {
            let regionsTableViewCell = tableView.dequeueReusableCell(withIdentifier: "RegionsCell", for: indexPath) as! RegionsCell
            regionsTableViewCell.viewModel = viewModel.viewModelForRegionsCell(at: indexPath.row)
            
            UIView.animate(withDuration: MarkersRegionsViewController.CellFadeInDuration) {
                regionsTableViewCell.contentView.alpha = 1.0
            }
            
            return regionsTableViewCell
        } else {
            let markersTableViewCell = tableView.dequeueReusableCell(withIdentifier: "MarkersCell", for: indexPath) as! MarkersCell
            markersTableViewCell.viewModel = viewModel.viewModelForMarkersCell(at: indexPath.row)
            
            UIView.animate(withDuration: MarkersRegionsViewController.CellFadeInDuration) {
                markersTableViewCell.contentView.alpha = 1.0
            }
            
            return markersTableViewCell
        }
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if tableView == regionsTableView {
            if let regionsCellViewModel = viewModel.viewModelForRegionsCell(at: indexPath.row) {
                regionsCellViewModel.unbindAll()
            }
        } else {
            if let markersCellViewModel = viewModel.viewModelForMarkersCell(at: indexPath.row) {
                markersCellViewModel.unbindAll()
            }
        }
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        
        if tableView == regionsTableView {
            os_log("%s regionsTableView didSelectRowAt", log: .blogic, type: .info, MarkersRegionsViewController.Tag)
            
            viewModel.tapRegionsCell(at: indexPath.row)
        } else {
            os_log("%s markersTableView didSelectRowAt", log: .blogic, type: .info, MarkersRegionsViewController.Tag)
            
            viewModel.tapMarkersCell(at: indexPath.row)
        }
    }

    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return false
    }
}

extension MarkersRegionsViewController: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        scrollViewStoppedScrolling(scrollView)
    }

    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if !decelerate {
            scrollViewStoppedScrolling(scrollView)
        }
    }

    func scrollViewStoppedScrolling(_ scrollView: UIScrollView) {
        let x = Float(scrollView.contentOffset.x)
        let y = Float(scrollView.contentOffset.y)
        
        if scrollView == regionsTableView {
            viewModel.regionsScrollViewOffset.value = (x, y)
        } else {
            viewModel.markersScrollViewOffset.value = (x, y)
        }
    }
}

extension MarkersRegionsViewController {
    class func FromStoryboard(with viewModel: MarkersRegionsViewModel) -> MarkersRegionsViewController {
        let markersRegionsViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: MarkersRegionsViewController.Tag) as! MarkersRegionsViewController
        markersRegionsViewController.viewModel = viewModel
        return markersRegionsViewController
    }
}

fileprivate extension MarkersRegionsViewController {
    private static let Tag = "MarkersRegionsViewController"
    
    private static let CellFadeInDuration = 0.25
}
