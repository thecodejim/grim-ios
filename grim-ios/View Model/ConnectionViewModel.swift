
import Foundation
import os.log

class ConnectionViewModel {
    enum ViewState {
        case initial
        case hasWifi
        case hasHost
        case connected
        case demo
    }
    
    enum StatusIconState {
        case noGo
        case go
        case demo
    }
    
    var networkController: ReaperNetwork
    
    typealias VoidClosure = ()->()
    
    var onPressCloseButton: VoidClosure?
    var onPressDemoModeButton: VoidClosure?
    var onPressCancelDemoModeButton: VoidClosure?
    
    var wifiIconStatus = Dynamic(StatusIconState.noGo)
    var hostIconStatus = Dynamic(StatusIconState.noGo)
    var connectionIconStatus = Dynamic(StatusIconState.noGo)
    
    var hostTextFieldText = Dynamic("")
    
    var isDemoModeButtonHidden = Dynamic(false)
    var isCancelDemoModeButtonHidden = Dynamic(true)
    
    func pressCloseButton() {
        if let onPressCloseButton = onPressCloseButton {
            onPressCloseButton()
        }
    }
    
    func userDidType(text: String) {
        didUserType = true
        
        if networkController.networkState == .demo {
            networkController.demoMode = false
        }
        
        if reaperHostRegEx.matches(text) {
            os_log("%s user entered valid ip address", log: .blogic, type: .info, ConnectionViewModel.Tag)
            
            networkController.host = text
        } else {
            networkController.host = ""
        }
    }
    
    func pressDemoModeButton() {
        if let onPressDemoModeButton = onPressDemoModeButton {
            onPressDemoModeButton()
        }
    }
    
    func pressCancelDemoModeButton() {
        if let onPressCancelDemoModeButton = onPressCancelDemoModeButton {
            onPressCancelDemoModeButton()
        }
    }
    
    init(network: ReaperNetwork) {
        self.networkController = network
        
        networkController.addNetworkStateObserverAndFire(self)  { [weak self] state in
            guard let strongSelf = self else {
                return
            }
            
            switch state {
            case .initial:
                strongSelf.wifiIconStatus.value = .noGo
                strongSelf.hostIconStatus.value = .noGo
                strongSelf.connectionIconStatus.value = .noGo
                
                strongSelf.isDemoModeButtonHidden.value = false
                strongSelf.isCancelDemoModeButtonHidden.value = true
            case .hasWiFi:
                strongSelf.wifiIconStatus.value = .go
                strongSelf.hostIconStatus.value = .noGo
                strongSelf.connectionIconStatus.value = .noGo
                
                strongSelf.isDemoModeButtonHidden.value = false
                strongSelf.isCancelDemoModeButtonHidden.value = true
            case .hasHost:
                strongSelf.wifiIconStatus.value = .go
                strongSelf.hostIconStatus.value = .go
                strongSelf.connectionIconStatus.value = .noGo
                
                strongSelf.isDemoModeButtonHidden.value = false
                strongSelf.isCancelDemoModeButtonHidden.value = true
            case .connected:
                strongSelf.wifiIconStatus.value = .go
                strongSelf.hostIconStatus.value = .go
                strongSelf.connectionIconStatus.value = .go
                
                strongSelf.isDemoModeButtonHidden.value = false
                strongSelf.isCancelDemoModeButtonHidden.value = true
                
                if strongSelf.didUserType {
                    strongSelf.dismissConnectionViewAfterDelay()
                }
            case .demo:
                strongSelf.wifiIconStatus.value = .demo
                strongSelf.hostIconStatus.value = .demo
                strongSelf.connectionIconStatus.value = .demo
                
                strongSelf.hostTextFieldText.value = ""
                
                strongSelf.isDemoModeButtonHidden.value = true
                strongSelf.isCancelDemoModeButtonHidden.value = false
            }
            
            if state != .demo && strongSelf.didUserType == false {
                strongSelf.hostTextFieldText.value = strongSelf.networkController.host
            }
        }
    }
    
    private let reaperHostRegEx = NSRegularExpression("^(http://)?[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}:[0-9]+$")
    
    private var didUserType = false
    
    private func dismissConnectionViewAfterDelay() {
        let closeDelayTime = ConnectionViewModel.CloseOnConnectDelayTimeSeconds
        
        DispatchQueue.main.asyncAfter(deadline: .now() + closeDelayTime) {
            self.dismissConnectionView()
        }
    }
    
    private func dismissConnectionView() {
        if let onPressCloseButton = onPressCloseButton {
            onPressCloseButton()
        }
    }
}

fileprivate extension ConnectionViewModel {
    private static let Tag = "ConnectionViewModel"
    
    private static let CloseOnConnectDelayTimeSeconds = 0.5
}
