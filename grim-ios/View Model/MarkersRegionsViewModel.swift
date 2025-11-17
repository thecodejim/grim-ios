
import Foundation

class MarkersRegionsViewModel {
    var networkController: ReaperNetwork
    
    var model: ReaperMarkersRegions {
        didSet {
            onDidSetModel()
        }
    }
    
    let numberOfSectionsInTableView = 1
    
    var numberOfRowsInRegionsTableView = Dynamic(0)
    var numberOfRowsInMarkersTableView = Dynamic(0)
    
    var isShowingNoRegionsLabel = Dynamic(false)
    
    var regionsScrollViewOffset: Dynamic<(Float,Float)> = Dynamic((0.0, 0.0))
    var markersScrollViewOffset: Dynamic<(Float,Float)> = Dynamic((0.0, 0.0))
    
    func viewModelForRegionsCell(at index: Int) -> RegionsCellViewModel? {
        if index < regionsCellViewModels.count {
            return regionsCellViewModels[index]
        }
        
        return nil
    }
    
    func viewModelForMarkersCell(at index: Int) -> MarkersCellViewModel? {
        if index < markersCellViewModels.count {
            return markersCellViewModels[index]
        }
        
        return nil
    }
    
    func tapRegionsCell(at row: Int) {
        guard row < regionsCellViewModels.count else {
            return
        }
        
        let cellViewModel = regionsCellViewModels[row]
        
        let startPosition = cellViewModel.model.startPosition
        
        networkController.sendSetPositionToReaper(with: startPosition)
    }
    
    func tapMarkersCell(at row: Int) {
        guard row < markersCellViewModels.count else {
            return
        }
        
        let cellViewModel = markersCellViewModels[row]
        
        let startPosition = cellViewModel.model.startPosition
        
        networkController.sendSetPositionToReaper(with: startPosition)
    }
    
    init(network: ReaperNetwork, model: ReaperMarkersRegions) {
        self.networkController = network
        self.model = model
        
        onDidSetModel()
    }
    
    private var regionsCellViewModels: [RegionsCellViewModel] = []
    private var markersCellViewModels: [MarkersCellViewModel] = []
    
    private func onDidSetModel() {
        let newNumberOfRegionsRows = model.regionList.regions.count
        let newNumberOfMarkersRows = model.markerList.markers.count
        
        if numberOfRowsInRegionsTableView.value != newNumberOfRegionsRows {
            regionsCellViewModels = []
        }
        
        if numberOfRowsInMarkersTableView.value != newNumberOfMarkersRows {
            markersCellViewModels = []
        }
        
        updateRegionsCellViewModels()
        updateMarkersCellViewModels()
        
        numberOfRowsInRegionsTableView.value = newNumberOfRegionsRows
        numberOfRowsInMarkersTableView.value = newNumberOfMarkersRows
        
        isShowingNoRegionsLabel.value = newNumberOfRegionsRows == 0
    }
    
    private func updateRegionsCellViewModels() {
        for (index, region) in model.regionList.regions.enumerated() {
            var cellViewModel: RegionsCellViewModel
            
            if index < regionsCellViewModels.count {
                cellViewModel = regionsCellViewModels[index]
                cellViewModel.model = region
            } else {
                cellViewModel = RegionsCellViewModel(model: region)
                regionsCellViewModels.append(cellViewModel)
            }
            
            cellViewModel.onTapRegionLoopButton = { [unowned self] startPos, endPos in
                self.networkController.sendLoopRegionToReaper(start: startPos, end: endPos)
            }
        }
    }
    
    private func updateMarkersCellViewModels() {
        for (index, marker) in model.markerList.markers.enumerated() {
            var cellViewModel: MarkersCellViewModel
            
            if index < markersCellViewModels.count {
                cellViewModel = markersCellViewModels[index]
                cellViewModel.model = marker
            } else {
                cellViewModel = MarkersCellViewModel(model: marker)
                markersCellViewModels.append(cellViewModel)
            }
        }
    }
}
