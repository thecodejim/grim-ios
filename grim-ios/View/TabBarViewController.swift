
import UIKit
import os.log

class TabBarViewController: BaseViewController {
    var viewModel: TabBarViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        subscribeToNotifications()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        viewModel.currentView.fire()
    }
    
    override func tag() -> String {
        return TabBarViewController.Tag
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let connectionViewController = segue.destination as! ConnectionViewController
        connectionViewController.modalPresentationCapturesStatusBarAppearance = true
        connectionViewController.viewModel = viewModel.connectionViewModel
    }
    
    override func bindUI() {
        os_log("%s bindUI", log: .appCycle, type: .info, TabBarViewController.Tag)
        
        viewModel.notificationViewState.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let notificationViewState = $0
            
            strongSelf.runOnMain {
                switch notificationViewState {
                case .disconnected:
                    strongSelf.notificationLabel.textColor = .red
                case .connected:
                    strongSelf.notificationLabel.textColor = .green
                case .demo:
                    strongSelf.notificationLabel.textColor = .orange
                }
            }
        }
        
        viewModel.notificationViewText.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let notificationViewText = $0
            
            strongSelf.runOnMain {
                strongSelf.notificationLabel.text = notificationViewText
            }
        }
        
        viewModel.isShowingConnectionView.bind { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isShowingConnectionView = $0
            
            strongSelf.runOnMain {
                if isShowingConnectionView {
                    strongSelf.performSegue(withIdentifier: "ShowConnectionView", sender: nil)
                } else {
                    strongSelf.dismiss(animated: true, completion: nil)
                }
            }
        }
        
        viewModel.currentView.bind { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            guard let contentView = strongSelf.contentView else {
                return
            }
            
            let currentView = $0
            
            strongSelf.runOnMain {
                switch currentView {
                case .transport:
                    if !(strongSelf.currentViewController is TransportViewController) {
                        strongSelf.currentViewController?.remove()
                        let transportViewModel = strongSelf.viewModel.transportViewModel
                        strongSelf.currentViewController = TransportViewController.FromStoryboard(with: transportViewModel)
                        strongSelf.add(strongSelf.currentViewController!, to: contentView)
                    }
                case .mixer:
                    if !(strongSelf.currentViewController is MixerViewController) {
                        strongSelf.currentViewController?.remove()
                        let mixerViewModel = strongSelf.viewModel.mixerViewModel
                        strongSelf.currentViewController = MixerViewController.FromStoryboard(with: mixerViewModel)
                        strongSelf.add(strongSelf.currentViewController!, to: contentView)
                    }
                case .markersregions:
                    if !(strongSelf.currentViewController is MarkersRegionsViewController) {
                        strongSelf.currentViewController?.remove()
                        let markersRegionsViewModel = strongSelf.viewModel.markersRegionsViewModel
                        strongSelf.currentViewController = MarkersRegionsViewController.FromStoryboard(with: markersRegionsViewModel)
                        strongSelf.add(strongSelf.currentViewController!, to: contentView)
                    }
                case .actions:
                    if !(strongSelf.currentViewController is ActionsViewController) {
                        strongSelf.currentViewController?.remove()
                        let actionsViewModel = strongSelf.viewModel.actionsViewModel
                        strongSelf.currentViewController = ActionsViewController.FromStoryboard(with: actionsViewModel)
                        strongSelf.add(strongSelf.currentViewController!, to: contentView)
                    }
                }
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .appCycle, type: .info, TabBarViewController.Tag)
        
        viewModel.notificationViewState.listener = nil
        viewModel.notificationViewText.listener = nil
        viewModel.isShowingConnectionView.listener = nil
        viewModel.currentView.listener = nil
    }
    
    private var currentViewController: UIViewController?
    
    private func subscribeToNotifications() {
        let notificationCenter = NotificationCenter.default
        notificationCenter.addObserver(self, selector: .appMovedToForeground, name: UIApplication.didBecomeActiveNotification, object: nil)
        notificationCenter.addObserver(self, selector: .appMovedToBackground, name: UIApplication.willResignActiveNotification, object: nil)
    }
    
    @objc func appMovedToForeground() {
        os_log("%s appMovedToForeground", log: .appCycle, type: .info, TabBarViewController.Tag)
        
        viewModel.appMovedToForeground()
    }
    
    @objc func appMovedToBackground() {
        os_log("%s appMovedToBackground", log: .appCycle, type: .info, TabBarViewController.Tag)
        
        viewModel.appMovedToBackground()
    }
    
    @IBOutlet private weak var contentView: UIView!
    @IBOutlet private weak var notificationView: UIView!
    @IBOutlet private weak var tabBarView: UIView!
    
    @IBOutlet private weak var notificationLabel: UILabel!
    @IBOutlet private weak var notificationButton: UIButton!
    
    @IBOutlet private weak var transportButton: HighlightButton!
    @IBOutlet private weak var mixerButton: HighlightButton!
    @IBOutlet private weak var markersRegionsButton: HighlightButton!
    @IBOutlet private weak var actionsButton: HighlightButton!
    
    @IBAction func onTapNotificationView(sender: UIButton) {
        os_log("%s onTapNotificationView", log: .blogic, type: .info, TabBarViewController.Tag)
        
        viewModel.tapNotificationView()
    }
    
    @IBAction func onTransportButton(sender: UIButton) {
        os_log("%s onTransportButton", log: .blogic, type: .info, TabBarViewController.Tag)
        
        viewModel.tapTransportButton()
    }
    
    @IBAction func onMixerButton(sender: UIButton) {
        os_log("%s onMixerButton", log: .blogic, type: .info, TabBarViewController.Tag)
        
        viewModel.tapMixerButton()
    }
    
    @IBAction func onMarkersRegionsButton(sender: UIButton) {
        os_log("%s onMarkersRegionsButton", log: .blogic, type: .info, TabBarViewController.Tag)
        
        viewModel.tapMarkersRegionsButton()
    }
    
    @IBAction func onActionsButton(sender: UIButton) {
        os_log("%s onActionsButton", log: .blogic, type: .info, TabBarViewController.Tag)
        
        viewModel.tapActionsButton()
    }
}

fileprivate extension TabBarViewController {
    private static let Tag = "TabBarViewController"
}

fileprivate extension Selector {
    static let appMovedToForeground = #selector(TabBarViewController.appMovedToForeground)
    static let appMovedToBackground = #selector(TabBarViewController.appMovedToBackground)
    static let onTapNotificationView = #selector(TabBarViewController.onTapNotificationView)
}
