///
/// Reaper returns all data as a UTF-8 String.
/// Fields are delimited by `\t` and lines by `\n`.
///
/// `serialize()` must provide a `String` representation
/// of the model.
///
/// `pretty()` will provide a `String` suitable for printing to the
/// console.
///
import Foundation

protocol ReaperModel {
    func serialize() -> String
    func pretty() -> String
}
