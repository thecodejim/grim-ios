
import Foundation

class DemoAudioPlayer {
    private static let NumberOfTracks = 6
    private static let TrackPlayDelay = 0.25
    private static let TempoChangeTime = 92.571
    private static let IntroTempo = 70
    private static let SongTempo = 170
    private static let BeatsPerMeasure = 4
    
    private var tracks: [DemoAudioTrack]
    
    private var lastStartTime: TimeInterval = 0.0
    
    private var isRepeatOn = false
    
    private var commandStates: [String:ReaperCommandState] = [:]
    
    private var playstate = ReaperPlaystate.stopped {
        didSet {
            switch playstate {
            case .stopped:
                stop()
                setTime(to: lastStartTime)
            case .playing:
                if oldValue == .recording {
                    return
                }
                setTime(to: lastStartTime)
                play()
            case .paused:
                lastStartTime = tracks[1].currentTime
                stop()
            case .recording:
                if oldValue == .playing {
                    return
                }
                setTime(to: lastStartTime)
                play()
            case .recordingPaused:
                lastStartTime = tracks[1].currentTime
                stop()
            }
        }
    }
    
    init() {
        let master = DemoAudioTrack()
        master.isMasterTrack = true
        master.trackNumber = 0
        master.trackName = "Master"
        
        let introPath = "0_intro.mp3"
        let intro = DemoAudioTrack(with: introPath)
        intro.trackNumber = 1
        intro.trackName = "Intro"
        intro.color = 21131714
        
        let voxPath = "1_vox.mp3"
        let vox = DemoAudioTrack(with: voxPath)
        vox.trackNumber = 2
        vox.trackName = "Vox"
        vox.color = 29374911
        
        let guitarsPath = "2_guitars.mp3"
        let guitars = DemoAudioTrack(with: guitarsPath)
        guitars.trackNumber = 3
        guitars.trackName = "Guitars"
        guitars.color = 21546850
        
        let bassPath = "3_bass.mp3"
        let bass = DemoAudioTrack(with: bassPath)
        bass.trackNumber = 4
        bass.trackName = "Bass"
        bass.color = 26843545
        
        let drumsPath = "4_drums.mp3"
        let drums = DemoAudioTrack(with: drumsPath)
        drums.trackNumber = 5
        drums.trackName = "Drums"
        drums.color = 33227392
        
        tracks = [master, intro, vox, guitars, bass, drums]
        
        setOnDidFinishPlayingCallback()
        
        preloadPlayers()
    }
    
    private func setOnDidFinishPlayingCallback() {
        let intro = tracks[1]
        
        intro.onDidFinishPlaying = { [unowned self] in
            if self.isRepeatOn {
                self.setTime(to: 0)
                self.play()
            } else {
                self.playstate = .stopped
            }
        }
    }
    
    private func preloadPlayers() {
        muteAllTracks()
        play()
        stop()
        goToStart()
        unmuteAllTracks()
    }
    
    private func play() {
        let delay = DemoAudioPlayer.TrackPlayDelay

        for track in tracks {
            track.play(with: delay)
        }
    }
    
    private func stop() {
        for track in tracks {
            track.stop()
        }
    }
    
    private func goToStart() {
        setTime(to: 0.0)
    }
    
    private func setTime(to time: TimeInterval) {
        for track in tracks {
            track.currentTime = time
        }
    }
    
    private func muteAllTracks() {
        for track in tracks {
            track.mute()
        }
    }
    
    private func unmuteAllTracks() {
        for track in tracks {
            track.unmute()
        }
    }
    
    @discardableResult
    func dataForResource(_ resource: ReaperResource) -> Data? {
        guard let urlRequest = resource.urlRequest() else {
            return Data()
        }
        
        let path = urlRequest.url!.path.components(separatedBy: "/_/")[1]
        
        var lines: [String] = []
        
        let tokens = path.components(separatedBy: ";")
        
        for token in tokens {
            switch token {
            case "TRANSPORT":
                lines.append(getTransport())
            case "BEATPOS":
                lines.append(getBeatPos())
            case "NTRACK":
                lines.append(getNumberOfTracks())
            case "TRACK":
                lines.append(getTrackList())
            case "MARKER":
                lines.append(reaperMarkersString)
            case "REGION":
                lines.append(reaperRegionsString)
            default:
                if token.starts(with: "SET") {
                    let tokens = token.components(separatedBy: "/")
                    
                    let setCommand = tokens[1]
                    
                    switch setCommand {
                    case "POS":
                        let value = tokens[2]
                        
                        if let seconds = Double(value) {
                            lastStartTime = seconds
                            setTime(to: seconds)
                        }
                    case "TRACK":
                        let trackNumber = Int(tokens[2])!
                        
                        let command = tokens[3]
                        
                        let value = (tokens[4])
                        
                        tracks[trackNumber].runCommand(command, with: value)
                        
                        if trackNumber == 0 {
                            let masterTrack = tracks[0]
                            
                            if command == "MUTE" {
                                if masterTrack.trackFlags.contains(.muted) {
                                    muteAllTracks()
                                } else {
                                    unmuteAllTracks()
                                }
                            }
                        } else {
                            if command == "SOLO" {
                                updateSoloTracks()
                            }
                        }
                    default:
                        break
                    }
                } else {
                    let commandTokens = token.components(separatedBy: "/")
                    
                    if commandTokens.count == 1 {
                        let command = commandTokens[0]
                        
                        sendAction(with: command)
                    } else {
                        let command = commandTokens[1]
                        
                        lines.append(getCommandState(command))
                    }
                }
            }
        }
        
        let line = lines.reduce("") { startLine, line in
            return startLine + line + "\n"
        }
        
        return line.data(using: .utf8)
    }
    
    private func sendAction(with command: String) {
        switch command {
        case "1007":
            switch playstate {
            case .stopped:
                playstate = .playing
            case .playing:
                playstate = .playing
            case .paused:
                playstate = .playing
            case .recording:
                playstate = .playing
            case .recordingPaused:
                playstate = .recording
            }
        case "1008":
            switch playstate {
            case .stopped:
                playstate = .paused
            case .playing:
                playstate = .paused
            case .paused:
                playstate = .playing
            case .recording:
                playstate = .recordingPaused
            case .recordingPaused:
                playstate = .recording
            }
        case "1013":
            switch playstate {
            case .stopped:
                playstate = .recording
            case .playing:
                playstate = .recording
            case .paused:
                playstate = .recording
            case .recording:
                playstate = .playing
            case .recordingPaused:
                playstate = .recording
            }
        case "1068":
            isRepeatOn = !isRepeatOn
        case "40527":
            clearTrackPeaks()
        case "40667":
            playstate = .stopped
        default:
            if let commandState = commandStates[command] {
                let state = commandState.commandState
                
                if state == .off {
                    commandStates[command] = ReaperCommandState(commandID: command, commandState: .on)
                } else {
                    commandStates[command] = ReaperCommandState(commandID: command, commandState: .off)
                }
            } else {
                let commandState = ReaperCommandState(commandID: command, commandState: .off)
                commandStates[command] = commandState
            }
        }
    }
    
    private func getCommandState(_ command: String) -> String {
        if let commandState = commandStates[command] {
            let state = commandState.commandState
            
            return "CMDSTATE\t\(command)\t\(state.rawValue)"
        } else {
            let commandState = ReaperCommandState(commandID: command, commandState: .off)
            
            commandStates[command] = commandState
            
            let state = commandState.commandState
            
            return "CMDSTATE\t\(command)\t\(state.rawValue)"
        }
    }
    
    private func getTransport() -> String {
        let playstate = self.playstate.serialize()
        let seconds = tracks[1].currentTime
        let position = seconds
        let isRepeatOn = self.isRepeatOn ? "1" : "0"
        let positionString = getPositionBeats(from: seconds)
        let positionBeats = position

        let transportString = "TRANSPORT\t\(playstate)\t\(position)\t\(isRepeatOn)\t\(positionString)\t\(positionBeats)"
        
        return transportString
    }
    
    private func getBeatPos() -> String {
        let playstate = self.playstate.serialize()
        let seconds = tracks[1].currentTime
        let position = seconds
        let fullBeatPosition = "0.0"
        let measureCount = "0"
        let beatsInMeasure = "0.0"
        let timeSignatureNumerator = "4"
        let timeSignatureDenominator = "4"

        let beatPosString = "BEATPOS\t\(playstate)\t\(position)\t\(fullBeatPosition)\t\(measureCount)\t\(beatsInMeasure)\t\(timeSignatureNumerator)\t\(timeSignatureDenominator)"
        
        return beatPosString
    }
    
    private func getPositionBeats(from seconds: TimeInterval) -> String {
        let tempoChangeTime = DemoAudioPlayer.TempoChangeTime
        let secondsPerMinute = 60.0
        let introTempo = DemoAudioPlayer.IntroTempo
        let songTempo = DemoAudioPlayer.SongTempo
        let beatsPerMeasure = DemoAudioPlayer.BeatsPerMeasure
        
        if seconds == 0 {
            return "0.0.00"
        } else if seconds < tempoChangeTime {
            let beatsPerMinute = introTempo
            let beatsPerSecond = Double(beatsPerMinute) / secondsPerMinute
            let beats = seconds * beatsPerSecond
            let measures = Int(floor(beats / Double(beatsPerMeasure)))
            let count = beats - Double(measures * beatsPerMeasure) + 1
            
            return "\(measures).\(String(format: "%0.2f", count))"
        } else {
            let beatsPerMinuteOld = introTempo
            let beatsPerSecondOld = Double(beatsPerMinuteOld) / secondsPerMinute
            let beatsOld = tempoChangeTime * beatsPerSecondOld
            let measuresOld = Int(floor(beatsOld / Double(beatsPerMeasure)))
            
            let beatsPerMinuteNew = songTempo
            let beatsPerSecondNew = Double(beatsPerMinuteNew) / secondsPerMinute
            let secondsNew = seconds - tempoChangeTime
            let beatsNew = secondsNew * beatsPerSecondNew
            let measuresNew = Int(floor(beatsNew / Double(beatsPerMeasure)))
            let countNew = beatsNew - Double(measuresNew * beatsPerMeasure) + 1
            
            let measures = measuresOld + measuresNew
            
            return "\(measures).\(String(format: "%0.2f", countNew))"
        }
    }
    
    private func getNumberOfTracks() -> String {
        let numberOfTracks = DemoAudioPlayer.NumberOfTracks
        return "NTRACK\t\(numberOfTracks)"
    }
    
    private func getTrackList() -> String {
        let masterTrack = tracks[0]
        let highestPowerAndPeak = highestTrackPowerAndPeak()
        masterTrack.masterAveragePower = highestPowerAndPeak.0
        masterTrack.masterPeak = highestPowerAndPeak.1
        
        let line = tracks.reduce("") { startLine, track in
            return startLine + track.getTrackString() + "\n"
        }
        
        return line
    }
    
    private func updateSoloTracks() {
        var atLeastOneTrackIsSolo = false
        
        for track in tracks {
            if track.trackFlags.contains(.solo) {
                atLeastOneTrackIsSolo = true
                
                track.unmute()
            } else {
                track.mute()
            }
        }
        
        if !atLeastOneTrackIsSolo {
            for track in tracks {
                if !track.trackFlags.contains(.muted) {
                    track.unmute()
                }
            }
        }
    }
    
    private func clearTrackPeaks() {
        for track in tracks {
            track.clearPeak()
        }
    }
    
    private func highestTrackPowerAndPeak() -> (Int, Int) {
        var highestPower = -1600
        var highestPeak = -1600
        
        for track in tracks[1..<tracks.count] {
            if track.lastMeterPos > highestPower {
                highestPower = track.lastMeterPos
            }
            
            if track.lastMeterPeak > highestPeak {
                highestPeak = track.lastMeterPeak
            }
        }
        
        return (highestPower, highestPeak)
    }
    
    private let reaperMarkersString = "MARKER_LIST\nMARKER\tStart\t1\t0.000000000000000\t0\nMARKER\t\t2\t25.714285714283999\t0\nMARKER\t\t3\t27.428571428569729\t0\nMARKER\t\t4\t53.142857142855448\t0\nMARKER\t\t5\t87.428571428569725\t0\nMARKER\tIntro Band\t6\t92.571428571427802\t0\nMARKER\t\t7\t103.865546218486614\t0\nMARKER\tVerse 1\t8\t115.159663865545426\t0\nMARKER\t\t9\t126.453131817345209\t0\nMARKER\tChorus\t10\t137.747899159663177\t0\nMARKER\t\t11\t149.042016806722870\t0\nMARKER\tVerse 2\t12\t160.336134453780517\t0\nMARKER\t\t13\t171.630252100839698\t0\nMARKER\tChorus\t14\t185.747899159662779\t0\nMARKER\t\t15\t197.042016806720255\t0\nMARKER\tBreakdown\t16\t211.159663865545497\t0\nMARKER\t\t17\t222.453781512604053\t0\nMARKER\tBreakdown 2\t18\t233.747899159662609\t0\nMARKER\t\t19\t245.042016806722984\t0\nMARKER\tChorus\t20\t256.336134453782449\t0\nMARKER\t\t21\t267.630252100841915\t0\nMARKER\tOutro\t22\t281.747899159662438\t0\nMARKER\tEnd\t23\t290.218487394956981\t0\nMARKER_LIST_END"
    
    private let reaperRegionsString = "REGION_LIST\nREGION\tIntro\t1\t0.000000000000000\t115.159663865545198\t21692546\nREGION\tVerse\t2\t115.159663865545198\t137.747899159662836\t23257947\nREGION\tChorus\t3\t137.747899159662836\t160.336134453780517\t32694549\nREGION\tVerse\t4\t160.336134453780517\t185.747899159662836\t23257947\nREGION\tChorus\t5\t185.747899159662836\t211.159663865545213\t32694549\nREGION\tBreakdown\t6\t211.159663865545213\t256.336134453780517\t26626816\nREGION\tChorus\t7\t256.336134453780517\t281.747899159662836\t32694549\nREGION\tOutro\t8\t281.747899159662836\t290.218487394956981\t33521664\nREGION_LIST_END"
}
