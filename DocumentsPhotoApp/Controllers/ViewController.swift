//
//  ViewController.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 17.06.2026.
//

import UIKit

class ViewController: UIViewController {

    //MARK: - UI
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 120
        tableView.register(PhotoCell.self, forCellReuseIdentifier: PhotoCell.reuseID)
        return tableView
    }()

    
    //MARK: - Data
    private let fileStorage = PhotoFileStorage()
    private var photoNames: [String] = []
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupNavigationBar()
        setupTableView()
        reloadPhotos()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reloadPhotos()
    }

    //MARK: - Setup
    private func setupNavigationBar() {
        title = "Documents"
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Добавить фотографию",
            style: .plain,
            target: self,
            action: #selector(addPhotoTapped)
        )
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    //MARK: - Data handling
    
    private func reloadPhotos() {
        photoNames = fileStorage.fetchPhotoNames()
        tableView.reloadData()
    }
    
    @objc private func addPhotoTapped() {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        present(picker, animated: true)
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        photoNames.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: PhotoCell.reuseID,
            for: indexPath
        ) as? PhotoCell else {
            return UITableViewCell()
        }
        
        let name = photoNames[indexPath.row]
        cell.configure(with: fileStorage.image(named: name), title: name)
        return cell
    }
}

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(
            style: .destructive,
            title: "Удалить"
        ) { [weak self] _, _, completion in
            guard let self else { completion(false); return  }
            let name = self.photoNames[indexPath.row]
            let success = self.fileStorage.deletePhoto(named: name)
            if success {
                self.photoNames.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .automatic)
            }
            completion(success)
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
}

extension ViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {
        picker.dismiss(animated: true)
        guard let image = info[.originalImage] as? UIImage else { return }
        if fileStorage.savePhoto(image) != nil {
            reloadPhotos()
        }
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}

