
import Foundation
import AVFoundation

class DemoAudioTrack: NSObject, AVAudioPlayerDelegate {
    private static let IntitalMeterValue = -1500
    
    var trackNumber: Int = 0
    var trackName: String = ""
    var trackFlags: ReaperTrackFlags = .init(rawValue: 0)
    var volume: Float = 0.0
    var pan: Float = 0.0
    var widthPan2: Float = 1.0
    var panMode: ReaperTrackPanMode = .stereoBalanceMonoPan
    var sendCount: Int = 0
    var receiveCount: Int = 0
    var hardwareOutCount: Int = 0
    var color: Int = 0
    
    var isMasterTrack = false
    
    private var player: AVAudioPlayer? = nil
    
    private var _lastMeterPeak: Int = DemoAudioTrack.IntitalMeterValue
    
    var lastMeterPeak: Int {
        get {
            var newPeak: Int
            
            if isMasterTrack {
                newPeak = masterPeak
            } else {
                newPeak = Int(player?.peakPower(forChannel: 0) ?? Float(DemoAudioTrack.IntitalMeterValue))
            }
            
            if newPeak > _lastMeterPeak {
                _lastMeterPeak = newPeak
            }
            
            return _lastMeterPeak
        }
    }
    
    var lastMeterPos: Int {
        get {
            if isMasterTrack {
                return masterAveragePower
            }
            
            if let averagePower = player?.averagePower(forChannel: 0) {
                let adjustedPower = averagePower * 10
                
                return Int(adjustedPower)
            }
            
            return DemoAudioTrack.IntitalMeterValue
        }
    }
    
    var currentTime: TimeInterval {
        get {
            return player?.currentTime ?? 0.0
        }
        set(newValue) {
            player?.currentTime = newValue
        }
    }
    
    var masterAveragePower: Int = -16
    var masterPeak: Int = -16
    
    var onDidFinishPlaying: (()->())?
    
    init(with filename: String? = nil) {
        super.init()
        
        if let filename = filename {
            let path = Bundle.main.path(forResource: filename, ofType: nil)!
            let url = URL(fileURLWithPath: path)
            
            player = try? AVAudioPlayer(contentsOf: url)
            player?.isMeteringEnabled = true
        }
        
        volume = player?.volume ?? 1.0
        
        player?.delegate = self
    }
    
    func stop() {
        player?.stop()
    }
    
    func play(with delay: TimeInterval) {
        let now = player?.deviceCurrentTime ?? 0.0
        
        let playTime = now + delay
        
        player?.play(atTime: playTime)
    }
    
    func runCommand(_ command: String, with value: String) {
        switch command {
        case "FX":
            if trackFlags.contains(.hasFX) {
                trackFlags.remove(.hasFX)
            } else {
                trackFlags.insert(.hasFX)
            }
        case "MUTE":
            if trackFlags.contains(.muted) {
                trackFlags.remove(.muted)
                
                unmute()
            } else {
                trackFlags.insert(.muted)
                
                mute()
            }
        case "PAN":
            pan = Float(value) ?? 0.0
            
            player?.pan = pan
        case "RECARM":
            if trackFlags.contains(.recordArmed) {
                trackFlags.remove(.recordArmed)
            } else {
                trackFlags.insert(.recordArmed)
            }
        case "RECMON":
            if trackFlags.contains(.recordMonitoringOn) {
                trackFlags.remove(.recordMonitoringOn)
                trackFlags.insert(.recordMonitoringAuto)
            } else if trackFlags.contains(.recordMonitoringAuto) {
                trackFlags.remove(.recordMonitoringAuto)
            } else {
                trackFlags.insert(.recordMonitoringOn)
            }
        case "SOLO":
            if trackFlags.contains(.solo) {
                trackFlags.remove(.solo)
            } else {
                trackFlags.insert(.solo)
            }
        case "VOL":
            let volume = Float(value)!
            
            let unitIntervalValue = ReaperTrack.UnitIntervalValueFor(volume)
            
            self.volume = unitIntervalValue
            
            player?.setVolume(unitIntervalValue, fadeDuration: 0)
        case "WIDTH":
            widthPan2 = Float(value) ?? 1.0
        default:
            break
        }
    }
    
    func mute() {
        if !trackFlags.contains(.solo) {
            player?.volume = 0.0
        }
    }
    
    func unmute() {
        player?.volume = volume
    }
    
    func clearPeak() {
        _lastMeterPeak = DemoAudioTrack.IntitalMeterValue
    }
    
    func getTrackString() -> String {
        player?.updateMeters()
        
        let number = String(trackNumber)
        let name = trackName
        let flags = String(trackFlags.rawValue)
        let volume = String(ReaperTrack.VolumeFor(self.volume))
        let pan = String(self.pan)
        let lastMeterPeak = String(self.lastMeterPeak)
        let lastMeterPos = String(self.lastMeterPos)
        let widthPan2 = String(self.widthPan2)
        let panMode = String(self.panMode.serialize())
        let sendCount = String(self.sendCount)
        let receiveCount = String(self.receiveCount)
        let hardwareOutCount = String(self.hardwareOutCount)
        let color = String(self.color)

        let trackString = "TRACK\t\(number)\t\(name)\t\(flags)\t\(volume)\t\(pan)\t\(lastMeterPeak)\t\(lastMeterPos)\t\(widthPan2)\t\(panMode)\t\(sendCount)\t\(receiveCount)\t\(hardwareOutCount)\t\(color)"
        
        return trackString
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        onDidFinishPlaying?()
    }
}
