///
/// A wrapper class that holds an array of `GrimAction` objects.
///
/// Instances of `GrimAction` that have command state get their
/// command IDs put into`reaperCommandIDsForStatefulActions`
///
/// The command IDs are made unique because we allow the Actions
/// view to have Actions with duplicate command IDs. This avoids us
/// polling Reaper with duplicate requests
///
/// `Init()` returns the default `GrimActionList` that ships
/// with the app
///
/// `TestData()` can be used during development to load up
/// multiple pages of Actions to test UI
///
import Foundation

struct GrimActionList {
    let actions: [GrimAction]
    
    var reaperCommandIDsForStatefulActions: [String]
}

extension GrimActionList {
    init(actions: [GrimAction]) {
        self.actions = actions
        
        let commandIDsForStatefulActions = actions.filter { $0.hasCommandState }.map { $0.reaperCommandID }
        
        // make unique
        reaperCommandIDsForStatefulActions = Array(Set(commandIDsForStatefulActions))
    }
}

extension GrimActionList {
    static func Init() -> GrimActionList {
        let recordModeNormal = GrimAction(identifier: UUID(), name: "Rec: Normal", description: "", reaperCommandID: "40252", hasCommandState: true, createdInDemoMode: false)
        let recordModeTimeSelectionAutoPunch = GrimAction(identifier: UUID(), name: "Rec: TSAP", description: "", reaperCommandID: "40076", hasCommandState: true, createdInDemoMode: false)
        let recordModeItemAutoPunch = GrimAction(identifier: UUID(), name: "Rec: IAP", description: "", reaperCommandID: "40253", hasCommandState: true, createdInDemoMode: false)
        
        let decreasePlayrate = GrimAction(identifier: UUID(), name: "Playrate -", description: "", reaperCommandID: "40525", hasCommandState: false, createdInDemoMode: false)
        let resetPlayrate = GrimAction(identifier: UUID(), name: "Playrate 1.0", description: "", reaperCommandID: "40521", hasCommandState: false, createdInDemoMode: false)
        let increasePlayrate = GrimAction(identifier: UUID(), name: "Playrate +", description: "", reaperCommandID: "40524", hasCommandState: false, createdInDemoMode: false)
        
        let snap = GrimAction(identifier: UUID(), name: "Snap", description: "", reaperCommandID: "1157", hasCommandState: true, createdInDemoMode: false)
        let gridLines = GrimAction(identifier: UUID(), name: "Grid Lines", description: "", reaperCommandID: "40145", hasCommandState: true, createdInDemoMode: false)
        let metronome = GrimAction(identifier: UUID(), name: "Metronome", description: "", reaperCommandID: "40364", hasCommandState: true, createdInDemoMode: false)
        
        let prevTab = GrimAction(identifier: UUID(), name: "Prev Tab", description: "", reaperCommandID: "40862", hasCommandState: false, createdInDemoMode: false)
        let nextTab = GrimAction(identifier: UUID(), name: "Next Tab", description: "", reaperCommandID: "40861", hasCommandState: false, createdInDemoMode: false)
        let closeTab = GrimAction(identifier: UUID(), name: "Close Tab", description: "", reaperCommandID: "40860", hasCommandState: false, createdInDemoMode: false)
        
        let clearTimeSelection = GrimAction(identifier: UUID(), name: "Clear Time Selection", description: "", reaperCommandID: "40020", hasCommandState: false, createdInDemoMode: false)
        let clearPeaks = GrimAction(identifier: UUID(), name: "Clear Peaks", description: "", reaperCommandID: "40527", hasCommandState: false, createdInDemoMode: false)
        
        return GrimActionList(actions: [recordModeNormal, recordModeTimeSelectionAutoPunch, recordModeItemAutoPunch,
                                        decreasePlayrate, resetPlayrate, increasePlayrate,
                                        snap, gridLines, metronome,
                                        prevTab, nextTab, closeTab,
                                        clearTimeSelection, clearPeaks])
    }
}

extension GrimActionList {
    static func TestData() -> GrimActionList {
        let grimActionListInit = GrimActionList.Init()
        var grimActions: [GrimAction] = []
        
        for _ in 0...3 {
            grimActions += grimActionListInit.actions
        }
        
        return GrimActionList(actions: grimActions)
    }
}
