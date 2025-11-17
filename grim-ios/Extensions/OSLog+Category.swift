
import Foundation
import os.log

extension OSLog {
    static let appCycle     = OSLog(subsystem: Subsystem, category: "appcycle")
    static let blogic       = OSLog(subsystem: Subsystem, category: "blogic")
    static let network      = OSLog(subsystem: Subsystem, category: "network")
    static let parse        = OSLog(subsystem: Subsystem, category: "parse")
    static let viewCycle    = OSLog(subsystem: Subsystem, category: "viewcycle")
    static let coreData     = OSLog(subsystem: Subsystem, category: "coredata")
    
    private static var Subsystem = Bundle.main.bundleIdentifier!
}
