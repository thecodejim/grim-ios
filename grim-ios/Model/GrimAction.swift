///
/// Represents any Reaper Action. `GrimAction` is
/// persisted by CoreData and `Action` managed object.
///
/// - SeeAlso: `CoreDataController` for more info.
/// - SeeAlso: `GrimActionList` for more info.
///
import Foundation

struct GrimAction {
    let identifier: UUID
    let name: String
    let description: String
    let reaperCommandID: String
    let hasCommandState: Bool
    let createdInDemoMode: Bool
}

extension GrimAction {
    init(from action: Action) {
        name = action.name
        identifier = action.identifier
        description = action.actionDescription
        reaperCommandID = action.reaperCommandID
        hasCommandState = action.hasCommandState
        createdInDemoMode = action.createdInDemoMode
    }
}
