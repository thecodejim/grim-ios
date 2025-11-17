
import UIKit
import os.log

class BaseViewController: UIViewController {
    func tag() -> String {
        return BaseViewController.Tag
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        os_log("%s viewDidLoad", log: .viewCycle, type: .info, tag())
        
        bindUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        os_log("%s viewWillAppear", log: .viewCycle, type: .info, tag())
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        os_log("%s viewDidAppear", log: .viewCycle, type: .info, tag())
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        os_log("%s viewWillDisappear", log: .viewCycle, type: .info, tag())
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        os_log("%s viewDidDisappear", log: .viewCycle, type: .info, tag())
    }
    
    deinit {
        os_log("%s deinit", log: .viewCycle, type: .info, tag())
        
        unbindUI()
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    func bindUI() {}
    
    func unbindUI() {}
}

fileprivate extension BaseViewController {
    private static let Tag = "BaseViewController"
}
