
import XCTest

class ReaperPlaystateTests: XCTestCase {
    override func setUp() {}

    override func tearDown() {}
    
    func testInitFromLineReturnsCorrectModel() {
        let line = "6"
        
        let playstate = try! ReaperPlaystate(from: line)
        
        XCTAssertEqual(playstate.rawValue, 6)
    }
    
    func testSerializeReturnsCorrectString() {
        let line = "6"
        
        let playstate = try! ReaperPlaystate(from: line)
        
        let serialized = playstate.serialize()
        
        XCTAssertEqual(line, serialized)
    }

    func testInitFromLineThrowsWhenLineHasUnexpectedValue() {
        let line = "7"
        
        XCTAssertThrowsError(try ReaperPlaystate(from: line)) { error in
            let error = error as! ReaperPlaystate.ParsingFailedError
            
            switch error {
            case .unexpectedValue(let value):
                XCTAssertEqual(value, line)
            }
        }
    }
}
