
import UIKit
import os.log

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    private static let Tag = "SceneDelegate"
    
    private static let LoadTestActionList = false
    
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let _ = (scene as? UIWindowScene) else { return }
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let networkController = NetworkController(host: Defaults.LastGoodHost ?? "")

        let coreDataController = CoreDataController()
        
        let grimActionsCreatedInDemoMode = coreDataController.fetchGrimActionsCreatedInDemoMode()
        
        for grimAction in grimActionsCreatedInDemoMode {
            do {
                try coreDataController.delete(grimAction: grimAction)
            } catch {
                os_log("%s error: could not delete action due to core data error", log: .blogic, type: .error, SceneDelegate.Tag)
            }
        }
        
        let reaperTransportInit = ReaperTransport.InitModel()
        let reaperBeatPosInit = ReaperBeatPos.InitModel()
        let transportModelInit = (reaperTransportInit, reaperBeatPosInit)
        let reaperTrackListInit = ReaperTrackList.InitModel()
        let reaperMarkersRegionsInit = ReaperMarkersRegions.InitModel()
        
        let shouldLoadInitActions = !(Defaults.HasLoadedInitActions ?? false)
        
        if shouldLoadInitActions {
            os_log("%s first launch, loading initial action list", log: .blogic, type: .info, SceneDelegate.Tag)
            
            let initActions = GrimActionList.Init()
            
            do {
                try coreDataController.save(grimActionList: initActions)
                Defaults.HasLoadedInitActions = true
            } catch {
                os_log("%s error: could not save initial actions data", log: .blogic, type: .error, SceneDelegate.Tag)
            }
        }
        
        if SceneDelegate.LoadTestActionList {
            do {
                try coreDataController.save(grimActionList: GrimActionList.TestData())
            } catch {
                os_log("%s error: could not save test actions data", log: .blogic, type: .error, SceneDelegate.Tag)
            }
        }
        
        let grimActionList = coreDataController.fetchGrimActionList()

        let transportViewModel = TransportViewModel(network: networkController, model: transportModelInit)
        let mixerViewModel = MixerViewModel(network: networkController, model: reaperTrackListInit)
        let markersRegionsViewModel = MarkersRegionsViewModel(network: networkController, model: reaperMarkersRegionsInit)
        let actionsViewModel = ActionsViewModel(network: networkController, coreData: coreDataController, model: grimActionList)

        let tabBarViewModel = TabBarViewModel(network: networkController, coreData: coreDataController, transport: transportViewModel, mixer: mixerViewModel, markerRegion: markersRegionsViewModel, actions: actionsViewModel)
        
        let mainStoryBoard = UIStoryboard(name: "Main", bundle: nil)
        
        let tabBarViewController = mainStoryBoard.instantiateViewController(withIdentifier: "TabBarViewController") as! TabBarViewController
        tabBarViewController.viewModel = tabBarViewModel
        
        window = UIWindow(frame: windowScene.coordinateSpace.bounds)
        window?.windowScene = windowScene
        window?.rootViewController = tabBarViewController
        window?.makeKeyAndVisible()
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not neccessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }
}
