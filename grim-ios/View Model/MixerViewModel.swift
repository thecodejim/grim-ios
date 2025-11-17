
import Foundation

class MixerViewModel {
    var networkController: ReaperNetwork
    
    var model: ReaperTrackList {
        didSet {
            onDidSetModel()
        }
    }
    
    let numberOfSectionsInTableView = 1
    
    var numberOfRowsInTableView = Dynamic(0)
    
    var mixerTableViewScrollViewOffset: Dynamic<(Float,Float)> = Dynamic((0.0, 0.0))
    
    func viewModelForCell(at index: Int) -> MixerCellViewModel? {
        if index < cellViewModels.count {
            return cellViewModels[index]
        }
        
        return nil
    }
    
    func tapCell(at row: Int) {
        guard row < cellViewModels.count else {
            return
        }
        
        let cellViewModel = cellViewModels[row]
        cellViewModel.tapCell()
    }
    
    init(network: ReaperNetwork, model: ReaperTrackList) {
        self.networkController = network
        self.model = model
       
        onDidSetModel()
    }
    
    private var cellViewModels: [MixerCellViewModel] = []
    
    private func onDidSetModel() {
        let tracksCount = model.tracks.count
        
        if numberOfRowsInTableView.value != tracksCount {
            cellViewModels = []
        }
        
        updateCellViewModels()
        
        numberOfRowsInTableView.value = tracksCount
    }
    
    private func updateCellViewModels() {
        for (modelIndex, track) in model.tracks.enumerated() {
            var cellViewModel: MixerCellViewModel
            
            if modelIndex < cellViewModels.count {
                cellViewModel = cellViewModels[modelIndex]
                cellViewModel.model = track
            } else {
                cellViewModel = MixerCellViewModel(model: track)
                cellViewModels.append(cellViewModel)
            }
            
            cellViewModel.onPressRecordArmButton = { [unowned self] trackNumber in
                self.networkController.sendToggleTrackRecordArmToReaper(for: trackNumber)
            }
            
            cellViewModel.onPressRecordMonitorButton = { [unowned self] trackNumber in
                self.networkController.sendToggleTrackRecordMonitorToReaper(for: trackNumber)
            }
            
            cellViewModel.onPressMuteButton = { [unowned self] trackNumber in
                self.networkController.sendToggleTrackMuteToReaper(for: trackNumber)
            }
            
            cellViewModel.onPressSoloButton = { [unowned self] trackNumber in
                self.networkController.sendToggleTrackSoloToReaper(for: trackNumber)
            }
            
            cellViewModel.onPressFXButton = { [unowned self] trackNumber in
                self.networkController.sendToggleTrackFXToReaper(for: trackNumber)
            }
            
            cellViewModel.onSetTrackVolume = { [unowned self] trackNumber, volume in
                self.networkController.sendSetTrackVolumeToReaper(for: trackNumber, with: volume)
            }
            
            cellViewModel.onSetTrackPan = { [unowned self] trackNumber, pan in
                self.networkController.sendSetTrackPanToReaper(for: trackNumber, with: pan)
            }
            
            cellViewModel.onSetTrackWidth = { [unowned self] trackNumber, width in
                self.networkController.sendSetTrackWidthToReaper(for: trackNumber, with: width)
            }
            
            cellViewModel.onPressLastMeterPeakResetButton = {
                self.networkController.sendClearAllPeaksToReaper()
            }
            
            cellViewModel.onDoubleTapVolumeSliderThumb = { [unowned self] trackNumber in
                self.networkController.sendResetTrackVolumeToReaper(for: trackNumber)
            }
            
            cellViewModel.onDoubleTapPanSliderThumb = { [unowned self] trackNumber in
                self.networkController.sendResetTrackPanToReaper(for: trackNumber)
            }
            
            cellViewModel.onDoubleTapWidthSliderThumb = { [unowned self] trackNumber in
                self.networkController.sendResetTrackWidthToReaper(for: trackNumber)
            }
        }
    }
}
