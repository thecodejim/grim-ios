
import UIKit
import os.log

class ActionsViewController: BaseViewController {
    var viewModel: ActionsViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self, selector: .onOrientationDidChange, name: UIDevice.orientationDidChangeNotification, object: nil)
        
        noActionsLabel.text = "You have not added any actions.\nTap the + button above to add one."
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        viewModel.scrollViewOffset.fire()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        configureScrollView()
        configureContentView()
        
        removeButtons()
        removePages()
        updateScrollViewContentConstraints()
        addPages()
        updatePageConstraints()
        
        shouldFadeInButtons = true
        addButtons()
    }
    
    override func tag() -> String {
        return ActionsViewController.Tag
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let addActionViewController = segue.destination as! AddActionViewController
        addActionViewController.viewModel = viewModel.addActionViewModel
        addActionViewController.modalPresentationCapturesStatusBarAppearance = true
    }
    
    override func bindUI() {        
        os_log("%s bindUI", log: .blogic, type: .info, ActionsViewController.Tag)
        
        viewModel.isEditingButtons.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isEditingButtons = $0
            
            strongSelf.runOnMain {
                if isEditingButtons {
                    strongSelf.editButton.tintColor = .red
                } else {
                    strongSelf.editButton.tintColor = .white
                }
            }
        }
        
        viewModel.shouldReloadButtons.bind { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let shouldReloadButtons = $0
            
            if shouldReloadButtons {
                strongSelf.runOnMain {
                    strongSelf.removeButtons()
                    strongSelf.removePages()
                    strongSelf.updateScrollViewContentConstraints()
                    strongSelf.addPages()
                    strongSelf.updatePageConstraints()
                    
                    strongSelf.shouldFadeInButtons = false
                    strongSelf.addButtons()
                }
            }
        }

        viewModel.isShowingAddActionView.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isShowingAddActionView = $0
            
            strongSelf.runOnMain {
                if isShowingAddActionView {
                    strongSelf.performSegue(withIdentifier: "ShowAddAction", sender: nil)
                } else {
                    strongSelf.dismiss(animated: true, completion: nil)
                }
            }
        }
        
        viewModel.scrollViewOffset.bind { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let scrollViewOffset = $0
            
            let x = CGFloat(scrollViewOffset.0)
            let y = CGFloat(scrollViewOffset.1)
            
            let offset = CGPoint(x: x, y: y)
            
            strongSelf.runOnMain {
                if strongSelf.scrollView.contentOffset != offset {
                    if offset.x > strongSelf.scrollView.contentSize.width {
                        let offset = CGPoint(x: 0, y: y)
                        strongSelf.scrollView.setContentOffset(offset, animated: false)
                    } else {
                        strongSelf.scrollView.setContentOffset(offset, animated: false)
                    }
                }
            }
        }
        
        viewModel.isShowingNoActionsLabel.bindAndFire { [weak self] in
            guard let strongSelf = self else {
                return
            }
            
            let isShowingNoActionsLabel = $0
            
            strongSelf.runOnMain {
                strongSelf.noActionsLabel.isHidden = !isShowingNoActionsLabel
            }
        }
    }
    
    override func unbindUI() {
        os_log("%s unbindUI", log: .blogic, type: .info, ActionsViewController.Tag)
        
        viewModel.isEditingButtons.listener = nil
        viewModel.shouldReloadButtons.listener = nil
        viewModel.isShowingAddActionView.listener = nil
        viewModel.scrollViewOffset.listener = nil
        viewModel.isShowingNoActionsLabel.listener = nil
    }
    
    @objc func onOrientationDidChange() {
        runOnMain {
            self.removeButtons()
            self.removePages()
            self.updateScrollViewContentConstraints()
            self.addPages()
            self.updatePageConstraints()
            
            self.shouldFadeInButtons = true
            self.addButtons()
        }
    }
    
    private var scrollView: UIScrollView = UIScrollView()
    
    private var scrollViewContent: UIView = UIView()
    
    private var scrollViewContentWidthConstraint: NSLayoutConstraint?
    private var scrollViewContentHeightConstraint: NSLayoutConstraint?
    
    private var pages: [UIView] = []
    
    private var buttons: [UIButton] = []
    
    private var shouldFadeInButtons = false
    
    private var _buttonFadeInDuration = ActionsViewController.ButtonFadeInDurationInitial
    private var buttonFadeInDuration: TimeInterval {
        get {
            let oldDuration = _buttonFadeInDuration
            _buttonFadeInDuration += ActionsViewController.ButtonFadeInDurationStepValue
            return oldDuration
        }
        set {
            _buttonFadeInDuration = newValue
        }
    }
    
    private var isPortrait: Bool {
        let interfaceOrientation = view.window?.windowScene?.interfaceOrientation
        
        switch interfaceOrientation {
        case .landscapeLeft, .landscapeRight:
            return false
        case .portrait, .portraitUpsideDown:
            return true
        default:
            return true
        }
    }
    
    private var actionsPerRow: Int {
        if isPortrait {
            if UIDevice.current.userInterfaceIdiom == .pad {
                return ActionsViewController.ActionsPerRow_Portrait_iPad
            } else {
                return ActionsViewController.ActionsPerRow_Portrait
            }
        } else {
            return ActionsViewController.ActionsPerRow_Landscape
        }
    }
    
    private var rowsPerPage: Int {
        if isPortrait {
            return ActionsViewController.RowsPerPage_Portrait
        } else {
            if UIDevice.current.userInterfaceIdiom == .pad {
                return ActionsViewController.RowsPerPage_Landscape_iPad
            } else {
                return ActionsViewController.RowsPerPage_Landscape
            }
        }
    }
    
    private var actionsPerPage: Int {
        return actionsPerRow * rowsPerPage
    }
    
    private var buttonSpacing: CGFloat {
        if UIDevice.current.userInterfaceIdiom == .pad {
            return ActionsViewController.ButtonSpacing_iPad
        } else {
            return ActionsViewController.ButtonSpacing_iPhone
        }
    }
    
    private func configureScrollView() {
        scrollView.backgroundColor = .black
        scrollView.isPagingEnabled = true
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.delegate = self
        
        contentView.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: contentView.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            scrollView.widthAnchor.constraint(equalTo: contentView.widthAnchor),
            scrollView.heightAnchor.constraint(equalTo: contentView.heightAnchor),
        ])
    }
    
    private func configureContentView() {
        scrollViewContent.backgroundColor = .black
        scrollViewContent.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(scrollViewContent)
        
        NSLayoutConstraint.activate([
            scrollViewContent.topAnchor.constraint(equalTo:scrollView.topAnchor),
            scrollViewContent.leadingAnchor.constraint(equalTo:scrollView.leadingAnchor),
            scrollViewContent.trailingAnchor.constraint(equalTo:scrollView.trailingAnchor),
            scrollViewContent.bottomAnchor.constraint(equalTo:scrollView.bottomAnchor)
        ])
    }
    
    private func updateScrollViewContentConstraints() {
        let actions = viewModel.model.actions
        let count = actions.count
        let numberOfPages = numberOfPagesForActionCount(count)
        
        let scrollViewWidth = contentView.frame.size.width
        let scrollViewHeight = contentView.frame.size.height
        
        let contentWidth = scrollViewWidth * CGFloat(numberOfPages)
        
        if let oldWidthConstraint = scrollViewContentWidthConstraint {
            scrollViewContent.removeConstraint(oldWidthConstraint)
        }
        
        if let oldHeightConstraint = scrollViewContentHeightConstraint {
            scrollViewContent.removeConstraint(oldHeightConstraint)
        }
        
        scrollViewContentWidthConstraint = scrollViewContent.widthAnchor.constraint(equalToConstant: contentWidth)
        scrollViewContentHeightConstraint = scrollViewContent.heightAnchor.constraint(equalToConstant: scrollViewHeight)
        
        NSLayoutConstraint.activate([
            scrollViewContentWidthConstraint!,
            scrollViewContentHeightConstraint!
        ])
    }
    
    private func addPages() {
        let actions = viewModel.model.actions
        let count = actions.count
        let numberOfPages = numberOfPagesForActionCount(count)
        
        for _ in 0..<numberOfPages {
            let page = UIView()
            page.backgroundColor = .black
            page.translatesAutoresizingMaskIntoConstraints = false
            
            scrollViewContent.addSubview(page)
            
            pages.append(page)
        }
    }
    
    private func removePages() {
        for page in pages {
            page.removeFromSuperview()
        }
        
        pages.removeAll()
    }
    
    private func updatePageConstraints() {
        var lastPage = scrollViewContent
        
        for (i, page) in pages.enumerated() {
            var horizontalConstraint: NSLayoutConstraint
            
            if i == 0 {
                horizontalConstraint = NSLayoutConstraint(item: page, attribute: NSLayoutConstraint.Attribute.left, relatedBy: NSLayoutConstraint.Relation.equal, toItem: lastPage, attribute: NSLayoutConstraint.Attribute.left, multiplier: 1, constant: 0)
            } else {
                lastPage = pages[i - 1]
                
                horizontalConstraint = NSLayoutConstraint(item: page, attribute: NSLayoutConstraint.Attribute.left, relatedBy: NSLayoutConstraint.Relation.equal, toItem: lastPage, attribute: NSLayoutConstraint.Attribute.right, multiplier: 1, constant: 0)
            }
            
            let verticalConstraint = NSLayoutConstraint(item: page, attribute: NSLayoutConstraint.Attribute.centerY, relatedBy: NSLayoutConstraint.Relation.equal, toItem: scrollViewContent, attribute: NSLayoutConstraint.Attribute.centerY, multiplier: 1, constant: 0)
            let widthConstraint = NSLayoutConstraint(item: page, attribute: NSLayoutConstraint.Attribute.width, relatedBy: NSLayoutConstraint.Relation.equal, toItem: contentView, attribute: NSLayoutConstraint.Attribute.width, multiplier: 1, constant: 0)
            let heightConstraint = NSLayoutConstraint(item: page, attribute: NSLayoutConstraint.Attribute.height, relatedBy: NSLayoutConstraint.Relation.equal, toItem: scrollViewContent, attribute: NSLayoutConstraint.Attribute.height, multiplier: 1, constant: 0)
            
            NSLayoutConstraint.activate([horizontalConstraint, verticalConstraint, widthConstraint, heightConstraint])
        }
    }
    
    private func addButtons() {
        let actions = viewModel.model.actions
        
        var startIndex = 0
        
        for (i, page) in pages.enumerated() {
            let pageWidth = contentView.frame.size.width
            let pageHeight = contentView.frame.size.height
            
            let spacing = buttonSpacing
            
            let horizontalSpacingTotal = CGFloat(spacing * CGFloat((actionsPerRow + 1)))
            let verticalSpacingTotal = CGFloat(spacing * CGFloat(rowsPerPage + 1))
            
            let buttonWidth = (pageWidth - horizontalSpacingTotal) / CGFloat(actionsPerRow)
            let buttonHeight = (pageHeight - verticalSpacingTotal) / CGFloat(rowsPerPage)
            
            let widthConstrained = buttonWidth > buttonHeight
            
            let buttonSize = widthConstrained ? buttonHeight : buttonWidth
            
            var padding: CGFloat
            
            if widthConstrained {
                let buttonWidthTotal = buttonSize * CGFloat(actionsPerRow)
                padding = (pageWidth - buttonWidthTotal - horizontalSpacingTotal) / 2
            } else {
                let buttonHeightTotal = buttonSize * CGFloat(rowsPerPage)
                padding = (pageHeight - buttonHeightTotal - verticalSpacingTotal) / 2
            }
            
            var lastColumnButton = page
            
            var columnButtons: [UIButton] = []
            
            for j in 0..<rowsPerPage {
                var rowButtons: [UIButton] = []
                
                var lastRowButton = page
                
                for k in 0..<actionsPerRow {
                    let index = k + (j * actionsPerRow) + (i * actionsPerPage)
                    
                    guard index < actions.count else {
                        break
                    }
                    
                    let button = ActionButton()
                    button.alpha = shouldFadeInButtons ? 0 : 1
                    button.translatesAutoresizingMaskIntoConstraints = false
                    button.backgroundColor = .black
                    button.tintColor = .white
                    button.layer.cornerRadius = 5
                    button.layer.borderColor = UIColor.white.cgColor
                    button.setTitleColor(.white, for: .normal)
                    button.titleEdgeInsets = ActionsViewController.ButtonTitleInsets
                    button.titleLabel?.lineBreakMode = .byWordWrapping
                    button.titleLabel?.numberOfLines = 3
                    button.titleLabel?.textAlignment = .center
                    
                    var borderWidth: CGFloat
                    var fontSize: CGFloat
                    
                    if UIDevice.current.userInterfaceIdiom == .pad {
                        borderWidth = 3.0
                        fontSize = ActionsViewController.ButtonFontSize_iPad
                    } else {
                        borderWidth = 2.0
                        fontSize = ActionsViewController.ButtonFontSize_iPhone
                    }
                    
                    button.layer.borderWidth = borderWidth
                    
                    button.titleLabel?.font = UIFont.init(name: "HelveticaNeue", size: fontSize)
                    
                    button.viewModel = viewModel.viewModelForButton(at: index)
                    
                    page.addSubview(button)
                    
                    UIView.animate(withDuration: buttonFadeInDuration) {
                        button.alpha = 1.0
                    }
                    
                    rowButtons.append(button)
                    
                    buttons.append(button)
                    
                    var horizontalConstraint: NSLayoutConstraint
                    
                    if k == 0 {
                        var extraPaddingToCenterUp: CGFloat = 0.0
                        
                        if widthConstrained {
                            extraPaddingToCenterUp = padding
                        }
                        
                        columnButtons.append(button)
                        
                        horizontalConstraint = NSLayoutConstraint(item: button, attribute: NSLayoutConstraint.Attribute.left, relatedBy: NSLayoutConstraint.Relation.equal, toItem: lastRowButton, attribute: NSLayoutConstraint.Attribute.left, multiplier: 1, constant: spacing + extraPaddingToCenterUp)
                    } else {
                        lastRowButton = rowButtons[k - 1]
                        
                        horizontalConstraint = NSLayoutConstraint(item: button, attribute: NSLayoutConstraint.Attribute.left, relatedBy: NSLayoutConstraint.Relation.equal, toItem: lastRowButton, attribute: NSLayoutConstraint.Attribute.right, multiplier: 1, constant: spacing)
                    }
                    
                    var verticalConstraint: NSLayoutConstraint
                    
                    if j == 0 {
                        var extraPaddingToCenterUp: CGFloat = 0.0
                        
                        if !widthConstrained {
                            extraPaddingToCenterUp = padding
                        }
                        
                        verticalConstraint = NSLayoutConstraint(item: button, attribute: NSLayoutConstraint.Attribute.top, relatedBy: NSLayoutConstraint.Relation.equal, toItem: lastColumnButton, attribute: NSLayoutConstraint.Attribute.top, multiplier: 1, constant: spacing + extraPaddingToCenterUp)
                    } else {
                        lastColumnButton = columnButtons[j - 1]
                        
                        verticalConstraint = NSLayoutConstraint(item: button, attribute: NSLayoutConstraint.Attribute.top, relatedBy: NSLayoutConstraint.Relation.equal, toItem: lastColumnButton, attribute: NSLayoutConstraint.Attribute.bottom, multiplier: 1, constant: spacing)
                    }
                    
                    let widthConstraint = NSLayoutConstraint(item: button, attribute: NSLayoutConstraint.Attribute.width, relatedBy: NSLayoutConstraint.Relation.equal, toItem: nil, attribute: NSLayoutConstraint.Attribute.notAnAttribute, multiplier: 1, constant: buttonSize)
                    let heightConstraint = NSLayoutConstraint(item: button, attribute: NSLayoutConstraint.Attribute.height, relatedBy: NSLayoutConstraint.Relation.equal, toItem: nil, attribute: NSLayoutConstraint.Attribute.notAnAttribute, multiplier: 1, constant: buttonSize)
                    
                    NSLayoutConstraint.activate([horizontalConstraint, verticalConstraint, widthConstraint, heightConstraint])
                }
            }
            
            startIndex += actionsPerPage
            
            buttonFadeInDuration = ActionsViewController.ButtonFadeInDurationInitial
        }
    }
    
    private func removeButtons() {
        for button in buttons {
            button.removeFromSuperview()
        }
    }
    
    private func numberOfPagesForActionCount(_ count: Int) -> Int {
        let numberOfActions = count
        let numberOfPages = Int(ceil(Double(numberOfActions) / Double(actionsPerPage)))
        
        return numberOfPages
    }
    
    @IBOutlet weak var addButton: HighlightButton!
    @IBOutlet weak var editButton: HighlightButton!
    
    @IBOutlet weak var contentView: UIView!
    
    @IBOutlet weak var noActionsLabel: UILabel!
    
    @IBAction func onEditButton(sender: UIButton) {
        os_log("%s onEditButton", log: .blogic, type: .info, ActionsViewController.Tag)
        
        viewModel.pressEditButton()
    }
    
    @IBAction func onAddButton(sender: UIButton) {
        os_log("%s onAddButton", log: .blogic, type: .info, ActionsViewController.Tag)
        
        viewModel.pressAddButton()
    }
}

extension ActionsViewController: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        scrollViewStoppedScrolling(scrollView)
    }

    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if !decelerate {
            scrollViewStoppedScrolling(scrollView)
        }
    }

    func scrollViewStoppedScrolling(_ scrollView: UIScrollView) {
        let x = Float(scrollView.contentOffset.x)
        let y = Float(scrollView.contentOffset.y)
        
        viewModel.scrollViewOffset.value = (x, y)
    }
}

extension ActionsViewController {
    class func FromStoryboard(with viewModel: ActionsViewModel) -> ActionsViewController {
        let actionsViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: ActionsViewController.Tag) as! ActionsViewController
        actionsViewController.viewModel = viewModel
        return actionsViewController
    }
}

fileprivate extension ActionsViewController {
    private static let Tag = "ActionsViewController"
    
    private static let ActionsPerRow_Portrait = 3
    private static let ActionsPerRow_Portrait_iPad = 4
    private static let ActionsPerRow_Landscape = 6
    
    private static let RowsPerPage_Portrait = 5
    private static let RowsPerPage_Landscape = 2
    private static let RowsPerPage_Landscape_iPad = 3
    
    private static let ButtonSpacing_iPhone = CGFloat(8.0)
    private static let ButtonSpacing_iPad = CGFloat(16.0)
    
    private static let ButtonTitleInsets = UIEdgeInsets(top: 6.0, left: 6.0, bottom: 6.0, right: 6.0)
    
    private static let ButtonFontSize_iPhone = CGFloat(15.0)
    private static let ButtonFontSize_iPad = CGFloat(20.0)
    
    private static let ButtonFadeInDurationInitial = 0.25
    private static let ButtonFadeInDurationStepValue = 0.1
}

fileprivate extension Selector {
    static let onOrientationDidChange = #selector(ActionsViewController.onOrientationDidChange)
}
