///
/// A CoreData model of `GrimAction`
///
/// `Action` never leaves the CoreData layer to
/// avoid passing around a managed object.
///
/// - SeeAlso: `CoreDataController` for more info.
///
import Foundation
import CoreData

extension Action {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Action> {
        return NSFetchRequest<Action>(entityName: "Action")
    }
    
    @nonobjc public class func actionFetchRequest() -> NSFetchRequest<Action> {
        return Action.fetchRequest()
    }

    @NSManaged public var actionDescription: String
    @NSManaged public var createdInDemoMode: Bool
    @NSManaged public var hasCommandState: Bool
    @NSManaged public var identifier: UUID
    @NSManaged public var name: String
    @NSManaged public var reaperCommandID: String
}
