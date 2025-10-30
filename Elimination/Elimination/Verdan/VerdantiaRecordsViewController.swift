import UIKit

final class VerdantiaRecordsViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    let backdropView = UIImageView(image: UIImage(named: "elimImage"))
    let dimLayer = UIView()
    let table = UITableView(frame: .zero, style: .insetGrouped)
    let emptyLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Records"
        view.backgroundColor = .black
        configureBackdrop()
        configureNav()
        table.translatesAutoresizingMaskIntoConstraints = false
        table.dataSource = self
        table.delegate = self
        table.backgroundColor = .clear
        view.addSubview(table)
        NSLayoutConstraint.activate([
            table.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 15),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -15),
            table.bottomAnchor.constraint(equalTo: view.bottomAnchor,constant: -15)
        ])

        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyLabel.text = "No records yet. Play a game to create one."
        emptyLabel.textAlignment = .center
        emptyLabel.textColor = .white
        emptyLabel.numberOfLines = 0
        emptyLabel.alpha = 0.9
        view.addSubview(emptyLabel)
        NSLayoutConstraint.activate([
            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            emptyLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
        ])
        updateEmptyState()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        table.reloadData()
        updateEmptyState()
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
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Clear", style: .plain, target: self, action: #selector(onClearTapped))
        navigationItem.rightBarButtonItem?.tintColor = .white
    }

    @objc func onBackTapped() {
        navigationController?.popViewController(animated: true)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        VerdantiaRecordsStore.shared.records.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "c") ?? UITableViewCell(style: .subtitle, reuseIdentifier: "c")
        let rec = VerdantiaRecordsStore.shared.records[indexPath.row]
        cell.textLabel?.text = "Score: \(rec.score)  •  Mode: \(rec.hard ? "Hard" : "Easy")"
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        cell.detailTextLabel?.text = f.string(from: rec.date)
        return cell
    }

    @objc func onClearTapped() {
        let alert = UIAlertController(title: "Clear Records?", message: "This will remove all saved scores.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Clear", style: .destructive, handler: { _ in
            VerdantiaRecordsStore.shared.clear()
            self.table.reloadData()
            self.updateEmptyState()
        }))
        present(alert, animated: true)
    }

    func updateEmptyState() {
        let isEmpty = VerdantiaRecordsStore.shared.records.isEmpty
        emptyLabel.isHidden = !isEmpty
    }
}


