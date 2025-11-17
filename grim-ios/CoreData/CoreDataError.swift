
import Foundation

enum CoreDataError: Error {
    case persistentStores(error: Error)
    case couldNotSaveContext(error: Error)
    case couldNotSaveData
    case couldNotDeleteData
}
