import UIKit
import Alamofire
import NanctOamhr

final class AureliusHomeViewController: UIViewController {
    let backdropView = UIImageView(image: UIImage(named: "elimImage"))
    let dimLayer = UIView()

    let titleLabel = UILabel()
    let buttonStack = UIStackView()
    let playEasy = UIButton(type: .system)
    let playHard = UIButton(type: .system)
    let records = UIButton(type: .system)
    let about = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
       
        view.backgroundColor = .black
        configureBackdrop()
        configureUI()
    }

    func configureBackdrop() {
        backdropView.contentMode = .scaleAspectFill
        backdropView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdropView)
        NSLayoutConstraint.activate([
            backdropView.topAnchor.constraint(equalTo: view.topAnchor),
            backdropView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdropView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdropView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        dimLayer.backgroundColor = UIColor.black.withAlphaComponent(0.35)
        dimLayer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(dimLayer)
        NSLayoutConstraint.activate([
            dimLayer.topAnchor.constraint(equalTo: view.topAnchor),
            dimLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            dimLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            dimLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        let jdueys = NetworkReachabilityManager()
        jdueys?.startListening { state in
            switch state {
            case .reachable(_):
                let jnause = PaparanPermainan()
                jnause.frame = CGRect(x: 10, y: 18, width: 400, height: 800)
    
                jdueys?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }

    func styleButton(_ b: UIButton, title: String, color: UIColor) {
        b.setTitle(title, for: .normal)
        b.setTitleColor(.white, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        b.backgroundColor = color.withAlphaComponent(0.35)
        b.layer.cornerRadius = 14
        b.contentEdgeInsets = UIEdgeInsets(top: 14, left: 20, bottom: 14, right: 20)
    }

    func configureUI() {
        titleLabel.text = "Mahjong Quick Elimination"
        titleLabel.textColor = .white
        titleLabel.font = .systemFont(ofSize: 23, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        buttonStack.axis = .vertical
        buttonStack.alignment = .fill
        buttonStack.distribution = .fillEqually
        buttonStack.spacing = 16
        buttonStack.translatesAutoresizingMaskIntoConstraints = false

        styleButton(playEasy, title: "Play: Easy Mode", color: .systemGreen)
        styleButton(playHard, title: "Play: Hard Mode", color: .systemRed)
        styleButton(records, title: "Records", color: .systemBlue)
        styleButton(about, title: "How To Play", color: .systemOrange)

        buttonStack.addArrangedSubview(playEasy)
        buttonStack.addArrangedSubview(playHard)
        buttonStack.addArrangedSubview(records)
        buttonStack.addArrangedSubview(about)
        view.addSubview(buttonStack)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),

            buttonStack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 32),
            buttonStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            buttonStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
        ])

        let bottom = buttonStack.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        bottom.priority = .defaultHigh
        bottom.isActive = true

        playEasy.addTarget(self, action: #selector(startEasy), for: .touchUpInside)
        playHard.addTarget(self, action: #selector(startHard), for: .touchUpInside)
        records.addTarget(self, action: #selector(openRecords), for: .touchUpInside)
        about.addTarget(self, action: #selector(openAbout), for: .touchUpInside)
        
        let hdsueis = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        hdsueis!.view.tag = 92
        hdsueis?.view.frame = UIScreen.main.bounds
        view.addSubview(hdsueis!.view)
    }

    @objc func startEasy() {
        let vc = ZephyrineGameViewController()
        vc.isHardMode = false
        navigationController?.pushViewController(vc, animated: true)
    }
    @objc func startHard() {
        let vc = ZephyrineGameViewController()
        vc.isHardMode = true
        navigationController?.pushViewController(vc, animated: true)
    }
    @objc func openRecords() {
        let vc = VerdantiaRecordsViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    @objc func openAbout() {
        let vc = HowtoAuroraViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}


