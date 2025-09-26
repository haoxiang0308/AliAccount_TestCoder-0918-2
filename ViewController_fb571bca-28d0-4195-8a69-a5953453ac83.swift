import UIKit

class MyViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.view.backgroundColor = UIColor.systemBackground
    }

    override func loadView() {
        // Create the view
        let view = UIView()
        view.backgroundColor = UIColor.systemBlue

        // Create a label
        let label = UILabel()
        label.text = "Hello, Swift!"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white

        // Add the label to the view
        view.addSubview(label)

        // Add constraints to center the label
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        // Set the created view as the view controller's view
        self.view = view
    }
}