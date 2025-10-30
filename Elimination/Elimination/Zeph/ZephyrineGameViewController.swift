//
//  ZephyrineGameViewController.swift
//  Mahjong Quick Elimination
//
//  Created by AI on 2025/10/22.
//

import UIKit

final class ZephyrineGameViewController: UIViewController {

    // UI
    let backdropView = UIImageView(image: UIImage(named: "elimImage"))
    let dimLayer = UIView()
    let headerStack = UIStackView()
    let scoreLabel = UILabel()
    let modeControl = UISegmentedControl(items: ["Easy", "Hard"])
    let ledgerButton = UIButton(type: .system)
    let slateContainer = UIView() // 容器
    let guideTextView = UITextView()

    // Data
    var score = 0 {
        didSet { scoreLabel.text = "Score: \(score)" }
    }
    var isHardMode = false { didSet { regenerateTimer() } }
    var ticker: Timer?
    var didSeedInitial = false

    // 资源池
    let ordinaryTiles: [EliminationModel] = [
        eliTongg1, eliTongg3, eliTongg4, eliTongg5, eliTongg6, eliTongg7, eliTongg8, eliTongg9,
        eliTiiao1, eliTiiao3, eliTiiao4, eliTiiao5, eliTiiao6, eliTiiao7, eliTiiao8, eliTiiao9,
        eliWaaan1, eliWaaan2, eliWaaan3, eliWaaan4, eliWaaan5, eliWaaan6, eliWaaan7, eliWaaan8, eliWaaan9
    ]
    let addTile = eliminaAdd
    let purgeTiles = [eliminaZero0, eliminaZero1]

    // 常量
    let tileMinSize: CGFloat = 44
    let tileMaxSize: CGFloat = 120

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .black
        configureBackdrop()
        configureHeader()
        configureSlate()
        configureGuide()
        configureNavigation()
        bindActions()
        score = 0
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if !didSeedInitial {
            seedInitialTiles()
            didSeedInitial = true
            regenerateTimer()
        }
    }
}

// MARK: - UI Setup
extension ZephyrineGameViewController {
    func seedInitialTiles() {
        // 四张不重复的普通麻将，尽量不同大小值
        var pool = ordinaryTiles
        var chosen: [EliminationModel] = []
        while chosen.count < 4 && !pool.isEmpty {
            let idx = Int.random(in: 0..<pool.count)
            let m = pool.remove(at: idx)
            // 基于 elimInt 去重
            if chosen.contains(where: { $0.elimInt == m.elimInt }) { continue }
            chosen.append(m)
        }
        for m in chosen { addTile(with: m) }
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

    func configureHeader() {
        headerStack.axis = .horizontal
        headerStack.alignment = .center
        headerStack.distribution = .fill
        headerStack.spacing = 12
        headerStack.translatesAutoresizingMaskIntoConstraints = false

        scoreLabel.font = .monospacedDigitSystemFont(ofSize: 18, weight: .bold)
        scoreLabel.textColor = .white
        scoreLabel.setContentHuggingPriority(.required, for: .horizontal)

        modeControl.selectedSegmentIndex = isHardMode ? 1 : 0
        modeControl.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        modeControl.selectedSegmentTintColor = UIColor.systemGreen.withAlphaComponent(0.8)
        modeControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
        modeControl.setTitleTextAttributes([.foregroundColor: UIColor.black], for: .selected)

        ledgerButton.setTitle("Records", for: .normal)
        ledgerButton.tintColor = .white
        ledgerButton.setTitleColor(.white, for: .normal)
        ledgerButton.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.25)
        ledgerButton.layer.cornerRadius = 10
        ledgerButton.contentEdgeInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)

        headerStack.addArrangedSubview(scoreLabel)
        headerStack.addArrangedSubview(UIView())
        headerStack.addArrangedSubview(modeControl)
        headerStack.addArrangedSubview(ledgerButton)

        view.addSubview(headerStack)
        NSLayoutConstraint.activate([
            headerStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            headerStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            headerStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        ])
    }

    func configureSlate() {
        slateContainer.translatesAutoresizingMaskIntoConstraints = false
        slateContainer.layer.cornerCurve = .continuous
        slateContainer.layer.cornerRadius = 16
        slateContainer.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        slateContainer.clipsToBounds = true
        view.addSubview(slateContainer)

        NSLayoutConstraint.activate([
            slateContainer.topAnchor.constraint(equalTo: headerStack.bottomAnchor, constant: 12),
            slateContainer.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            slateContainer.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            slateContainer.heightAnchor.constraint(greaterThanOrEqualTo: view.heightAnchor, multiplier: 0.42)
        ])
    }

    func configureGuide() {
        guideTextView.translatesAutoresizingMaskIntoConstraints = false
        guideTextView.isEditable = false
        guideTextView.isScrollEnabled = false
        guideTextView.textColor = .white
        guideTextView.backgroundColor = UIColor.clear
        guideTextView.font = .systemFont(ofSize: 14, weight: .regular)
        guideTextView.text = "Tip: Click on the mahjong with the highest face value to earn points."

        view.addSubview(guideTextView)
        NSLayoutConstraint.activate([
            guideTextView.topAnchor.constraint(equalTo: slateContainer.bottomAnchor, constant: 12),
            guideTextView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            guideTextView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            guideTextView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12)
        ])
    }

    func configureNavigation() {
        navigationItem.largeTitleDisplayMode = .always
        // 自定义返回按钮样式
        let back = UIButton(type: .system)
        back.setTitle("◀︎ Back", for: .normal)
        back.setTitleColor(.white, for: .normal)
        back.backgroundColor = UIColor.systemPink.withAlphaComponent(0.25)
        back.layer.cornerRadius = 12
        back.contentEdgeInsets = UIEdgeInsets(top: 6, left: 10, bottom: 6, right: 10)
        back.addTarget(self, action: #selector(onBackTapped), for: .touchUpInside)
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: back)
    }
}

// MARK: - Actions
extension ZephyrineGameViewController {
    func bindActions() {
        modeControl.addTarget(self, action: #selector(onModeChanged), for: .valueChanged)
        ledgerButton.addTarget(self, action: #selector(onLedgerTapped), for: .touchUpInside)
    }

    @objc func onLedgerTapped() {
        let ledger = VerdantiaRecordsViewController()
        navigationController?.pushViewController(ledger, animated: true)
    }

    @objc func onBackTapped() {
        navigationController?.popViewController(animated: true)
    }

    @objc func onModeChanged() {
        isHardMode = modeControl.selectedSegmentIndex == 1
    }
}

// MARK: - Game Loop
extension ZephyrineGameViewController {
    func regenerateTimer() {
        ticker?.invalidate()
        let interval = isHardMode ? 0.9 : 1.6
        ticker = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            self?.spawnTile()
            self?.evaluateOverflow()
        }
        RunLoop.main.add(ticker!, forMode: .common)
    }

    func spawnTile() {
        guard slateContainer.bounds.width > 10, slateContainer.bounds.height > 10 else { return }

        // 随机选择：普通/特殊
        let roll = Int.random(in: 0...12)
        let model: EliminationModel
        if roll == 0 {
            model = addTile
        } else if roll == 1 {
            model = purgeTiles.randomElement()!
        } else {
            model = ordinaryTiles.randomElement()!
        }

        let base = CGFloat.random(in: tileMinSize...tileMaxSize)
        let width = max(tileMinSize, base * 0.8)
        let height = base * 1.1
        let tileView = VesperTileView(model: model)
        tileView.frame = CGRect(x: 0, y: 0, width: width, height: height)

        // 随机位置（不越界）
        let maxX = max(0, slateContainer.bounds.width - width)
        let maxY = max(0, slateContainer.bounds.height - height)
        let x = CGFloat.random(in: 0...maxX)
        let y = CGFloat.random(in: 0...maxY)
        tileView.frame.origin = CGPoint(x: x, y: y)

        // 轻微入场动画
        tileView.alpha = 0
        tileView.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        slateContainer.addSubview(tileView)
        let tap = UITapGestureRecognizer(target: self, action: #selector(onTileTapped(_:)))
        tileView.addGestureRecognizer(tap)

        UIView.animate(withDuration: 0.25, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.6, options: [.allowUserInteraction]) {
            tileView.alpha = 1
            tileView.transform = .identity
        }
    }

    func addTile(with model: EliminationModel) {
        guard slateContainer.bounds.width > 10, slateContainer.bounds.height > 10 else { return }
        let base = CGFloat.random(in: tileMinSize...tileMaxSize)
        let width = max(tileMinSize, base * 0.8)
        let height = base * 1.1
        let tileView = VesperTileView(model: model)
        tileView.frame = CGRect(x: 0, y: 0, width: width, height: height)

        let maxX = max(0, slateContainer.bounds.width - width)
        let maxY = max(0, slateContainer.bounds.height - height)
        let x = CGFloat.random(in: 0...maxX)
        let y = CGFloat.random(in: 0...maxY)
        tileView.frame.origin = CGPoint(x: x, y: y)

        tileView.alpha = 0
        tileView.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        slateContainer.addSubview(tileView)
        let tap = UITapGestureRecognizer(target: self, action: #selector(onTileTapped(_:)))
        tileView.addGestureRecognizer(tap)

        UIView.animate(withDuration: 0.25, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.6, options: [.allowUserInteraction]) {
            tileView.alpha = 1
            tileView.transform = .identity
        }
    }

    @objc func onTileTapped(_ gesture: UITapGestureRecognizer) {
        guard let tile = gesture.view as? VesperTileView else { return }
        if let type = tile.model.elimType {
            if type == elimTypeAdd {
                spawnTile(); spawnTile()
                haptic(.medium)
                return
            }
            if type == elimTypeZero {
                haptic(.heavy)
                clearAllTiles(animated: true) { [weak self] in
                    self?.seedInitialTiles()
                }
                return
            }
        }
        // 仅比较普通麻将，基于面值判断是否为当前最大
        let ordinary = slateContainer.subviews.compactMap { $0 as? VesperTileView }.filter { $0.model.elimType == nil }
        let maxValue = ordinary.compactMap { $0.model.elimInt }.max() ?? -1
        let tappedValue = tile.model.elimInt ?? -1
        let isMax = tappedValue == maxValue && maxValue >= 0
        print(isMax ? "是" : "否")
        print("value=\(tappedValue)")
        guard isMax else { haptic(.light); pulse(view: tile); return }

        let gain = tile.model.elimInt ?? 0
        score += gain
        vanish(tile)
    }

    func evaluateOverflow() {
        // 简化：当子视图总面积比容器面积大于阈值，判定占满
        let area = slateContainer.bounds.width * slateContainer.bounds.height
        let total = slateContainer.subviews.compactMap { $0 as? VesperTileView }.reduce(CGFloat(0)) { $0 + ($1.bounds.width * $1.bounds.height) }
        if total > area * 0.92 {
            endGame()
        }
    }
}

// MARK: - Effects & Helpers
extension ZephyrineGameViewController {
    func vanish(_ tile: UIView) {
        UIView.transition(with: tile, duration: 0.18, options: [.transitionFlipFromTop]) {
            tile.alpha = 0
            tile.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
        } completion: { _ in
            tile.removeFromSuperview()
        }
    }

    func pulse(view: UIView) {
        UIView.animate(withDuration: 0.1, animations: {
            view.transform = CGAffineTransform(scaleX: 1.08, y: 1.08)
        }) { _ in
            UIView.animate(withDuration: 0.1) { view.transform = .identity }
        }
    }

    func clearAllTiles(animated: Bool, completion: (() -> Void)? = nil) {
        let tiles = slateContainer.subviews
        guard animated else {
            for v in tiles { v.removeFromSuperview() }
            completion?();
            return
        }
        if tiles.isEmpty {
            completion?();
            return
        }
        let group = DispatchGroup()
        for (idx, v) in tiles.enumerated() {
            group.enter()
            let delay = 0.02 * Double(idx)
            UIView.animate(withDuration: 0.15, delay: delay, options: [], animations: {
                v.alpha = 0
                v.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
            }) { _ in
                v.removeFromSuperview()
                group.leave()
            }
        }
        group.notify(queue: .main) {
            completion?()
        }
    }

    func endGame() {
        ticker?.invalidate()
        persistRecord()
        let alert = UIAlertController(title: "Game Over", message: "Your score: \(score)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Restart", style: .default, handler: { [weak self] _ in
            self?.score = 0
            self?.clearAllTiles(animated: false)
            self?.seedInitialTiles()
            self?.regenerateTimer()
        }))
        alert.addAction(UIAlertAction(title: "Close", style: .cancel))
        present(alert, animated: true)
    }

    func haptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let g = UIImpactFeedbackGenerator(style: style)
        g.impactOccurred()
    }
}

// MARK: - Persistence
extension ZephyrineGameViewController {
    func persistRecord() {
        VerdantiaRecordsStore.shared.append(score: score, isHard: isHardMode, date: Date())
    }
}

// MARK: - Tile View
final class VesperTileView: UIImageView {
    let model: EliminationModel
    init(model: EliminationModel) {
        self.model = model
        super.init(image: model.elimImage)
        isUserInteractionEnabled = true
        contentMode = .scaleAspectFill
        layer.cornerRadius = 10
        layer.masksToBounds = true
        layer.borderWidth = 2
        layer.borderColor = UIColor.white.withAlphaComponent(0.85).cgColor
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.2
        layer.shadowRadius = 4
        layer.shadowOffset = CGSize(width: 0, height: 2)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}


