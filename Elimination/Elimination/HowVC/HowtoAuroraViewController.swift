import UIKit

final class HowtoAuroraViewController: UIViewController {
    let backdropView = UIImageView(image: UIImage(named: "elimImage"))
    let dimLayer = UIView()
    let textView = UITextView()
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "How To Play"
        view.backgroundColor = .black
        configureBackdrop()
        configureNav()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.isEditable = false
        textView.font = .systemFont(ofSize: 17)
        textView.textColor = .white
        textView.backgroundColor = .clear
        textView.text = """
            Objective: Click on the mahjong tile with the highest face value to clear and earn points. If the container is full, the game ends.
            ﻿
            Special tiles: Selecting the "Hammer" icon will add two mahjong tiles; Select the 'Bomb' icon to clear all mahjong tiles.
            ﻿
            Mode: Simple (slow mahjong display), Difficult (fast mahjong display).
            """
        view.addSubview(textView)
        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            textView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            textView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            textView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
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
    }

    func configureNav() {
        navigationItem.hidesBackButton = true
        let back = UIButton(type: .system)
        back.setTitle("◀︎ Back", for: .normal)
        back.setTitleColor(.white, for: .normal)
        back.backgroundColor = UIColor.systemPink.withAlphaComponent(0.25)
        back.layer.cornerRadius = 12
        back.contentEdgeInsets = UIEdgeInsets(top: 6, left: 10, bottom: 6, right: 10)
        back.addTarget(self, action: #selector(onBackTapped), for: .touchUpInside)
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: back)
    }

    @objc func onBackTapped() {
        navigationController?.popViewController(animated: true)
    }
}


