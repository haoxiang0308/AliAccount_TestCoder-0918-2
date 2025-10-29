import UIKit

class MyViewController: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var contentView: UIView?
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupConstraints()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // Any setup needed before the view appears
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        titleLabel?.text = "Welcome to My App"
        titleLabel?.textAlignment = .center
        titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        
        contentView?.backgroundColor = .systemGray6
        contentView?.layer.cornerRadius = 10
    }
    
    // MARK: - Constraints
    private func setupConstraints() {
        // Add any programmatic constraints here if needed
    }
    
    // MARK: - Actions
    @IBAction func buttonTapped(_ sender: UIButton) {
        print("Button tapped!")
        
        // Example action: present an alert
        let alert = UIAlertController(title: "Hello", message: "Button was tapped!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    // MARK: - Helper Methods
    private func performAction() {
        // Add your custom logic here
    }
}