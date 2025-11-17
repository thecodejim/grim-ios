
import UIKit

extension UIViewController {
    func add(_ child: UIViewController, to view: UIView) {
        addChild(child)
        
        child.view.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(child.view)
        
        NSLayoutConstraint.activate([
            child.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            child.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            child.view.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            child.view.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 0)
        ])
        
        child.didMove(toParent: self)
    }

    func remove() {
        guard parent != nil else {
            return
        }

        willMove(toParent: nil)
        view.removeFromSuperview()
        removeFromParent()
    }
}
