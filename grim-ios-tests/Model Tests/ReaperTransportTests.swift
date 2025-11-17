
import XCTest

class ReaperTransportTests: XCTestCase {
    override func setUp() {}

    override func tearDown() {}

    func testInitModelReturnsCorrectModel() {
        let initPlaystate = 0
        let initPositionSeconds: Float = 0.0
        let initIsRepeatOn = false
        let initPositionString = "0.0.00"
        let initPositionStringBeats = "0.0.00"
        
        let transportInit = ReaperTransport.InitModel()
        
        XCTAssertEqual(transportInit.playstate.rawValue, initPlaystate)
        XCTAssertEqual(transportInit.positionSeconds, initPositionSeconds)
        XCTAssertEqual(transportInit.isRepeatOn, initIsRepeatOn)
        XCTAssertEqual(transportInit.positionString, initPositionString)
        XCTAssertEqual(transportInit.positionStringBeats, initPositionStringBeats)
    }
    
    func testInitFromLineReturnsCorrectModel() {
        let line = "TRANSPORT\t1\t13.771323\t1\t5.1.07\t5.1.07"
        
        let transport = try! ReaperTransport(from: line)
        
        XCTAssertEqual(transport.playstate.rawValue, 1)
        XCTAssertEqual(transport.positionSeconds, 13.771323)
        XCTAssertEqual(transport.isRepeatOn, true)
        XCTAssertEqual(transport.positionString, "5.1.07")
        XCTAssertEqual(transport.positionStringBeats, "5.1.07")
    }
    
    func testSerializeReturnsCorrectString() {
        let line = "TRANSPORT\t1\t13.771323\t1\t5.1.07\t5.1.07"
        
        let transport = try! ReaperTransport(from: line)
        
        let serialized = transport.serialize()
        
        XCTAssertEqual(line, serialized)
    }

    func testInitFromLineThrowsWhenLineHasUnexpectedTokenCount() {
        let line = "TRANSPORT\t1\t13.771323\t1\t5.1.07\t5.1.07\tEXTRA_TOKEN"
        
        XCTAssertThrowsError(try ReaperTransport(from: line)) { error in
            XCTAssertEqual(error as! ReaperTransport.ParsingFailedError, ReaperTransport.ParsingFailedError.unexpectedTokenCount)
        }
    }
    
    func testInitFromLineThrowsWhenPositionSecondsIsWrongType() {
        let line = "TRANSPORT\t1\tWRONG_TYPE\t1\t5.1.07\t5.1.07"

        XCTAssertThrowsError(try ReaperTransport(from: line)) { error in
            XCTAssertEqual(error as! ReaperTransport.ParsingFailedError, ReaperTransport.ParsingFailedError.positionSeconds)
        }
    }
    
    func testInitFromLineThrowsWhenReapeatOnIsWrongType() {
        let line = "TRANSPORT\t1\t13.771323\tWRONG_TYPE\t5.1.07\t5.1.07"

        XCTAssertThrowsError(try ReaperTransport(from: line)) { error in
            XCTAssertEqual(error as! ReaperTransport.ParsingFailedError, ReaperTransport.ParsingFailedError.isRepeatOn)
        }
    }
    
    func testInitFromLineThrowsWhenReapeatOnIsNot0or1() {
        let line = "TRANSPORT\t1\t13.771323\t2\t5.1.07\t5.1.07"

        XCTAssertThrowsError(try ReaperTransport(from: line)) { error in
            XCTAssertEqual(error as! ReaperTransport.ParsingFailedError, ReaperTransport.ParsingFailedError.isRepeatOn)
        }
    }
    
    func testInitFromLineThrowsWhenPositionStringIsEmpty() {
        let line = "TRANSPORT\t1\t13.771323\t1\t\t5.1.07"

        XCTAssertThrowsError(try ReaperTransport(from: line)) { error in
            XCTAssertEqual(error as! ReaperTransport.ParsingFailedError, ReaperTransport.ParsingFailedError.positionString)
        }
    }
    
    func testInitFromLineThrowsWhenPositionStringBeatsIsEmpty() {
        let line = "TRANSPORT\t1\t13.771323\t1\t5.1.07\t"

        XCTAssertThrowsError(try ReaperTransport(from: line)) { error in
            XCTAssertEqual(error as! ReaperTransport.ParsingFailedError, ReaperTransport.ParsingFailedError.positionStringBeats)
        }
    }
    
    func testInitFromLinePerformance() {
        let line = "TRANSPORT\t1\t13.771323\t1\t5.1.07\t5.1.07"
        
        self.measure {
            let _ = try! ReaperTransport(from: line)
        }
    }
}
