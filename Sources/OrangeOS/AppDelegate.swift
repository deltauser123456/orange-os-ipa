import UIKit

@UIApplicationMain
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = OrangeHomeViewController()
        window?.makeKeyAndVisible()
        return true
    }
}

final class OrangeHomeViewController: UIViewController {
    private let orange = UIColor(red: 1.0, green: 0.36, blue: 0.05, alpha: 1.0)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.10, green: 0.07, blue: 0.06, alpha: 1.0)

        let background = CAGradientLayer()
        background.colors = [
            UIColor(red: 0.20, green: 0.08, blue: 0.03, alpha: 1).cgColor,
            UIColor(red: 0.06, green: 0.05, blue: 0.05, alpha: 1).cgColor
        ]
        background.startPoint = CGPoint(x: 0, y: 0)
        background.endPoint = CGPoint(x: 1, y: 1)
        background.frame = view.bounds
        view.layer.insertSublayer(background, at: 0)

        let title = UILabel()
        title.text = "Orange OS"
        title.font = .systemFont(ofSize: 34, weight: .bold)
        title.textColor = .white
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "A fresh start for your iPhone"
        subtitle.font = .systemFont(ofSize: 15, weight: .medium)
        subtitle.textColor = UIColor(white: 1, alpha: 0.72)
        subtitle.textAlignment = .center

        let mark = UILabel()
        mark.text = "●"
        mark.font = .systemFont(ofSize: 76, weight: .black)
        mark.textColor = orange
        mark.textAlignment = .center

        let apps = UIStackView()
        apps.axis = .vertical
        apps.spacing = 12
        apps.distribution = .fillEqually

        for (name, symbol) in [("Notes", "📝"), ("Browser", "🌐"), ("Settings", "⚙️")] {
            let button = UIButton(type: .system)
            button.setTitle("\(symbol)   \(name)", for: .normal)
            button.setTitleColor(.white, for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
            button.backgroundColor = UIColor(white: 1, alpha: 0.10)
            button.layer.cornerRadius = 14
            button.heightAnchor.constraint(equalToConstant: 54).isActive = true
            button.addTarget(self, action: #selector(appTapped(_:)), for: .touchUpInside)
            apps.addArrangedSubview(button)
        }

        let footer = UILabel()
        footer.text = "ORANGE OS  •  CONCEPT 0.1"
        footer.font = .systemFont(ofSize: 10, weight: .bold)
        footer.textColor = UIColor(white: 1, alpha: 0.45)
        footer.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [mark, title, subtitle, apps, footer])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 18
        stack.setCustomSpacing(4, after: title)
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            apps.heightAnchor.constraint(equalToConstant: 186)
        ])
    }

    @objc private func appTapped(_ sender: UIButton) {
        let alert = UIAlertController(
            title: sender.title(for: .normal),
            message: "This Orange OS app is an early concept. More features are coming.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
