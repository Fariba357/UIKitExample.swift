import UIKit

// A simple UIKit ViewController demonstrating imperative UI setup
class ViewController: UIViewController {
    let label = UILabel()
    let button = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        // Configure label
        label.text = "Tap the button"
        label.textAlignment = .center
        label.frame = CGRect(x: 50, y: 200, width: 300, height: 50)
        view.addSubview(label)

        // Configure button
        button.setTitle("Click Me", for: .normal)
        button.frame = CGRect(x: 100, y: 300, width: 200, height: 50)
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        view.addSubview(button)
    }

    @objc func buttonTapped() {
        label.text = "Hello from UIKit!"
        print("Button tapped → Hello from UIKit!") // console output
    }
}
