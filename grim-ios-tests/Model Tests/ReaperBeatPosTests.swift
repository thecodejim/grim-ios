
import XCTest

class ReaperBeatPosTests: XCTestCase {
    override func setUp() {}

    override func tearDown() {}

    func testInitModelReturnsCorrectModel() {
        let initPlaystate = 0
        let initPositionSeconds = 0.000000000000000
        let initFullBeatPosition = 0.000000000000000
        let initMeasureCount = 0
        let initBeatsInMeasure = 0.000000000000000
        let initTimeSignatureNumerator = 0
        let initTimeSignatureDenominator = 0
        
        let beatPosInit = ReaperBeatPos.InitModel()
        
        XCTAssertEqual(beatPosInit.playstate.rawValue, initPlaystate)
        XCTAssertEqual(beatPosInit.positionSeconds, initPositionSeconds)
        XCTAssertEqual(beatPosInit.fullBeatPosition, initFullBeatPosition)
        XCTAssertEqual(beatPosInit.measureCount, initMeasureCount)
        XCTAssertEqual(beatPosInit.beatsInMeasure, initBeatsInMeasure)
        XCTAssertEqual(beatPosInit.timeSignatureNumerator, initTimeSignatureNumerator)
        XCTAssertEqual(beatPosInit.timeSignatureDenominator, initTimeSignatureDenominator)
    }
    
    func testInitFromLineReturnsCorrectModel() {
        let line = "BEATPOS\t1\t105.392656250044638\t144.326811756079792\t36\t0.326811756089803\t4\t4"
        
        let beatPos = try! ReaperBeatPos(from: line)
        
        XCTAssertEqual(beatPos.playstate.rawValue, 1)
        XCTAssertEqual(beatPos.positionSeconds, 105.392656250044638)
        XCTAssertEqual(beatPos.fullBeatPosition, 144.326811756079792)
        XCTAssertEqual(beatPos.measureCount, 36)
        XCTAssertEqual(beatPos.beatsInMeasure, 0.326811756089803)
        XCTAssertEqual(beatPos.timeSignatureNumerator, 4)
        XCTAssertEqual(beatPos.timeSignatureDenominator, 4)
    }
    
    func testSerializeReturnsCorrectString() {
        let line = "BEATPOS\t1\t105.39265625004464\t144.3268117560798\t36\t0.326811756089803\t4\t4"
        
        let beatPos = try! ReaperBeatPos(from: line)
        
        let serialized = beatPos.serialize()
        
        XCTAssertEqual(line, serialized)
    }

    func testInitFromLineThrowsWhenLineHasUnexpectedTokenCount() {
        let line = "BEATPOS\t1\t105.39265625004464\t144.3268117560798\t36\t0.326811756089803\t4\t4\tEXTRA_TOKEN"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.unexpectedTokenCount)
        }
    }
    
    func testInitFromLineThrowsWhenPositionSecondsIsWrongType() {
        let line = "BEATPOS\t1\tWRONG_TYPE\t144.3268117560798\t36\t0.326811756089803\t4\t4"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.positionSeconds)
        }
    }
    
    func testInitFromLineThrowsWhenFullBeatPositionIsWrongType() {
        let line = "BEATPOS\t1\t105.39265625004464\tWRONG_TYPE\t36\t0.326811756089803\t4\t4"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.fullBeatPosition)
        }
    }
    
    func testInitFromLineThrowsWhenMeasureCountIsWrongType() {
        let line = "BEATPOS\t1\t105.39265625004464\t144.3268117560798\tWRONG_TYPE\t0.326811756089803\t4\t4"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.measureCount)
        }
    }
    
    func testInitFromLineThrowsWhenBeatsInMeasureIsWrongType() {
        let line = "BEATPOS\t1\t105.39265625004464\t144.3268117560798\t36\tWRONG_TYPE\t4\t4"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.beatsInMeasure)
        }
    }
    
    func testInitFromLineThrowsWhenTimeSignatureNumeratorIsWrongType() {
        let line = "BEATPOS\t1\t105.39265625004464\t144.3268117560798\t36\t0.326811756089803\tWRONG_TYPE\t4"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.timeSignatureNumerator)
        }
    }
    
    func testInitFromLineThrowsWhenTimeSignatureDenominatorIsWrongType() {
        let line = "BEATPOS\t1\t105.39265625004464\t144.3268117560798\t36\t0.326811756089803\t4\tWRONG_TYPE"
        
        XCTAssertThrowsError(try ReaperBeatPos(from: line)) { error in
            XCTAssertEqual(error as! ReaperBeatPos.ParsingFailedError, ReaperBeatPos.ParsingFailedError.timeSignatureDenominator)
        }
    }
    
    func testInitFromLinePerformance() {
        let line = "BEATPOS\t1\t105.392656250044638\t144.326811756079792\t36\t0.326811756089803\t4\t4"
        
        self.measure {
            let _ = try! ReaperBeatPos(from: line)
        }
    }
}
