///
/// `Defaults` is a wrapper around `UserDefaults` that
///  is a little cleaner than using them directly.
///
/// `HasLoadedInitActions` is checked on app start so
/// we can load the `GrimActionList` that ships with the app.
/// Once the initial Actions are saved into CoreData this flag is set.
///
/// `LastGoodHost` contains the last IP address and port that
/// was successfully used to connect to Reaper. The key is checked
/// on app start and if we have a last good host we begin to poll
/// Reaper and connect if found.
///
/// **Example Host**
///
/// `192.168.1.12:8080`
///
import Foundation

struct Defaults {
    static var HasLoadedInitActions: Bool? {
        set {
            UserDefaults.standard.set(newValue, forKey: Defaults.HasLoadedInitActionsKey)
        }
        get {
            return UserDefaults.standard.bool(forKey: Defaults.HasLoadedInitActionsKey)
        }
    }
    
    static var LastGoodHost: String? {
        set {
            UserDefaults.standard.set(newValue, forKey: Defaults.LastGoodHostKey)
        }
        get {
            return UserDefaults.standard.string(forKey: Defaults.LastGoodHostKey)
        }
    }
}

fileprivate extension Defaults {
    private static let HasLoadedInitActionsKey = "has_loaded_init_actions"
    private static let LastGoodHostKey = "last_good_host"
}
