
import UIKit
import os.log

class MixerViewController: BaseViewController {
    var viewModel: MixerViewModel!
    
    override func tag() -> String {
        return MixerViewController.Tag
    }
    
    override func bindUI() {
        os_log("%s bindUI", log: .appCycle, type: .info, MixerViewController.Tag)
        
        viewModel.numberOfRowsInTableView.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let numberOfRows = $0
            
            strongSelf.runOnMain {
                if numberOfRows != strongSelf.tableView.numberOfRows(inSection: 0) {
                    strongSelf.tableView.reloadData()
                }
            }
        }
        
        viewModel.mixerTableViewScrollViewOffset.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let mixerTableViewScrollViewOffset = $0
            
            let x = CGFloat(mixerTableViewScrollViewOffset.0)
            let y = CGFloat(mixerTableViewScrollViewOffset.1)
            
            let offset = CGPoint(x: x, y: y)
            
            strongSelf.runOnMain {
                if strongSelf.tableView.contentOffset != offset {
                    strongSelf.tableView.setContentOffset(offset, animated: false)
                }
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .appCycle, type: .info, MixerViewController.Tag)
        
        viewModel.numberOfRowsInTableView.listener = nil
        viewModel.mixerTableViewScrollViewOffset.listener = nil
    }
    
    @IBOutlet weak var tableView: UITableView!
}

extension MixerViewController: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.numberOfSectionsInTableView
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRowsInTableView.value
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let mixerTableViewCell = tableView.dequeueReusableCell(withIdentifier: "MixerCell", for: indexPath) as! MixerCell
        mixerTableViewCell.viewModel = viewModel.viewModelForCell(at: indexPath.row)
        
        UIView.animate(withDuration: MixerViewController.CellFadeInDuration) {
            mixerTableViewCell.contentView.alpha = 1.0
        }
        
        return mixerTableViewCell
    }

    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let cellViewModel = viewModel.viewModelForCell(at: indexPath.row) {
            cellViewModel.unbindAll()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        
        viewModel.tapCell(at: indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return false
    }
}

extension MixerViewController: UIScrollViewDelegate {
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
        
        viewModel.mixerTableViewScrollViewOffset.value = (x, y)
    }
}

fileprivate extension MixerViewController {
    private static let Tag = "MixerViewController"
    
    private static let CellFadeInDuration = 0.25
}

extension MixerViewController {
    class func FromStoryboard(with viewModel: MixerViewModel) -> MixerViewController {
        let mixerViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: MixerViewController.Tag) as! MixerViewController
        mixerViewController.viewModel = viewModel
        
        return mixerViewController
    }
}
