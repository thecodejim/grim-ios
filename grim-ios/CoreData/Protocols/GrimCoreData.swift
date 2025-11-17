
import Foundation

protocol GrimCoreData {
    func fetchGrimActionList() -> GrimActionList
    func fetchGrimAction(with identifier: UUID) -> GrimAction?
    func fetchGrimActionsCreatedInDemoMode() -> [GrimAction]
    func save(grimActionList: GrimActionList) throws
    func save(grimAction: GrimAction) throws
    func delete(grimAction: GrimAction) throws
}
