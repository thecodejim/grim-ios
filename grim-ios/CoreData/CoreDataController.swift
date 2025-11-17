///
/// `CoreDataController` is responsible for app-wide CRUD operations.
///
/// Only one Entity `Action` is used. It is a CoreData model of `GrimAction`
///
/// `GrimAction` represents any Action that can be run in Reaper. All Reaper
/// Actions have a unique command ID and some have a boolean state. The app
/// allows the User to create as many Actions as they like and displays them
/// in the Actions view.
///
/// - Note: Duplicates are allowed. Each `Action` has a unique UUID identifer.
///
/// Any `GrimAction` created in Demo Mode will be deleted upon exit Demo
/// or on app start.
///
import Foundation
import CoreData
import os.log

class CoreDataController: GrimCoreData {
    func fetchGrimActionList() -> GrimActionList {
        let managedContext = persistentContainer.viewContext
        
        var actions: [Action]?
        
        managedContext.performAndWait {
            let fetchRequest = Action.actionFetchRequest()
            actions = try? fetchRequest.execute()
        }
        
        let grimActions = actions?.map { action in
            GrimAction(from: action)
        }
        
        let grimActionList = GrimActionList(actions: grimActions ?? [])
        
        return grimActionList
    }
    
    func fetchGrimAction(with identifier: UUID) -> GrimAction? {
        var grimAction: GrimAction?
        
        if let action = fetchAction(with: identifier) {
            grimAction = GrimAction(from: action)
        }
        
        return grimAction
    }
    
    func fetchGrimActionsCreatedInDemoMode() -> [GrimAction] {
        let managedContext = persistentContainer.viewContext
        
        var actions: [Action]?
        
        managedContext.performAndWait {
            let fetchRequest = Action.actionFetchRequest()
            fetchRequest.predicate = NSPredicate(format: "createdInDemoMode == YES")
            actions = try? fetchRequest.execute()
        }
        
        let grimActions = actions?.map { action in
            GrimAction(from: action)
        }
        
        return grimActions ?? []
    }
    
    func save(grimActionList: GrimActionList) throws {
        for action in grimActionList.actions {
            try save(grimAction: action)
        }
    }
    
    func save(grimAction: GrimAction) throws {
        let managedContext = persistentContainer.viewContext

        let uuid = grimAction.identifier
        
        var action = fetchAction(with: uuid)
        
        if action == nil {
            os_log("%s insert action", log: .coreData, type: .info, CoreDataController.Tag)
            
            let entity = NSEntityDescription.entity(forEntityName: "Action", in: managedContext)!
            action = NSManagedObject(entity: entity, insertInto: managedContext) as? Action
            action?.setValue(grimAction.identifier, forKeyPath: "identifier")
        } else {
            os_log("%s update action", log: .coreData, type: .info, CoreDataController.Tag)
        }
        
        action?.setValue(grimAction.name, forKeyPath: "name")
        action?.setValue(grimAction.description, forKeyPath: "actionDescription")
        action?.setValue(grimAction.reaperCommandID, forKeyPath: "reaperCommandID")
        action?.setValue(grimAction.hasCommandState, forKeyPath: "hasCommandState")
        action?.setValue(grimAction.createdInDemoMode, forKeyPath: "createdInDemoMode")

        do {
            try saveContext()
        } catch {
            os_log("%s error: could not save data", log: .coreData, type: .error, CoreDataController.Tag)
            
            throw CoreDataError.couldNotSaveData
        }
    }
    
    func delete(grimAction: GrimAction) throws {
        if let action = fetchAction(with: grimAction.identifier) {
            try delete(action: action)
        }
    }
    
    init() {
        os_log("%s init", log: .coreData, type: .info, CoreDataController.Tag)
    }
    
    deinit {
        os_log("%s deinit", log: .coreData, type: .info, CoreDataController.Tag)
    }
    
    private lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Grim")
        container.loadPersistentStores(completionHandler: { storeDescription, error in
            if let error = error as NSError? {
                os_log("%s error: could not load persistent stores", log: .coreData, type: .error, CoreDataController.Tag)
                
                fatalError("fatal error: could not load persistent stores, \(error), \(error.userInfo)")
            }
            
            os_log("%s persistent stores loaded", log: .coreData, type: .info, CoreDataController.Tag)
        })
        
        return container
    }()
    
    private func fetchAction(with identifier: UUID) -> Action? {
        let managedContext = persistentContainer.viewContext
        
        var action: Action?
        
        managedContext.performAndWait {
            let fetchRequest = Action.actionFetchRequest()
            fetchRequest.predicate = NSPredicate(format: "identifier == %@", identifier as CVarArg)
            fetchRequest.fetchLimit = 1
            action = (try? fetchRequest.execute())?.first
        }
        
        return action
    }
    
    private func delete(action: Action) throws {
        os_log("%s delete action", log: .coreData, type: .info, CoreDataController.Tag)
        
        let managedContext = persistentContainer.viewContext
        managedContext.delete(action)
        
        do {
            try saveContext()
        } catch {
            os_log("%s error: could not delete data", log: .coreData, type: .error, CoreDataController.Tag)
            
            throw CoreDataError.couldNotDeleteData
        }
    }
    
    private func saveContext() throws {
        let managedContext = persistentContainer.viewContext
        
        if managedContext.hasChanges {
            do {
                try managedContext.save()
            } catch {
                os_log("%s error: could not save context", log: .coreData, type: .error, CoreDataController.Tag)
                
                throw CoreDataError.couldNotSaveContext(error: error)
            }
        }
    }
}

fileprivate extension CoreDataController {
    private static let Tag = "CoreDataController"
}
