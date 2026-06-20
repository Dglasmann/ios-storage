//
//  PasswordViewController.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 20.06.2026.
//

import UIKit

final class PasswordViewController: UIViewController {
    
    private enum State {
        case create        // пароля нет — "Создать пароль"
        case repeatPass    // ввели первый раз — "Повторите пароль"
        case enter         // пароль есть - "Введите пароль"
    }
    
    private var state: State = . create
    private var firstPassword: String?
    var forceCreateMode = false
    
    //MARK: - UI
    
    private let textField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.borderStyle = .roundedRect
        textField.placeholder = "Пароль"
        textField.isSecureTextEntry = true
        textField.textContentType = .oneTimeCode
        
        return textField
    }()
    
    private let actionButton: UIButton = {
        let actionButton = UIButton(type: .system)
        actionButton.translatesAutoresizingMaskIntoConstraints = false
        actionButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        actionButton.setTitleColor(.white, for: .normal)
        actionButton.backgroundColor = .systemBlue
        actionButton.layer.cornerRadius = 10
        
        return actionButton
    }()
    
    private let errorLabel: UILabel = {
        let errorLabel = UILabel()
        errorLabel.translatesAutoresizingMaskIntoConstraints = false
        errorLabel.textColor = .systemRed
        errorLabel.font = .systemFont(ofSize: 14)
        errorLabel.numberOfLines = 0
        errorLabel.textAlignment = .center
        
        return errorLabel
    }()
    
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Пароль"
        setupLayout()
        if forceCreateMode {
            state = .create
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                barButtonSystemItem: .cancel,
                target: self,
                action: #selector(cancelTapped)
            )
        } else {
            state = KeychainService.shared.hasPassword ? .enter : .create
        }
        updateUI()
        actionButton.addTarget(self, action: #selector(actionTapped), for: .touchUpInside)
    }
    
    private func setupLayout() {
        view.addSubview(textField)
        view.addSubview(actionButton)
        view.addSubview(errorLabel)
        
        NSLayoutConstraint.activate([
            textField.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
            textField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            textField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            textField.heightAnchor.constraint(equalToConstant: 44),
            
            errorLabel.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 12),
            errorLabel.leadingAnchor.constraint(equalTo: textField.leadingAnchor),
            errorLabel.trailingAnchor.constraint(equalTo: textField.trailingAnchor),
            
            actionButton.topAnchor.constraint(equalTo: errorLabel.bottomAnchor, constant: 20),
            actionButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            actionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            actionButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            actionButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    //MARK: - UI state
    
    private func updateUI() {
        errorLabel.text = nil
        textField.text = nil
        
        switch state {
        case .create:
            actionButton.setTitle("Создать пароль", for: .normal)
        case .enter:
            actionButton.setTitle("Введите пароль", for: .normal)
        case .repeatPass:
            actionButton.setTitle("Повторите пароль", for: .normal)
        }
    }
    
    private func resetToCreate() {
        firstPassword = nil
        state = .create
        updateUI()
    }
    
    @objc private func actionTapped() {
        let input = textField.text ?? ""
        
        switch state {
        case .create:
            guard input.count >= 4 else {
                errorLabel.text = "Пароль должен быть не короче 4 символов"
                return
            }
            firstPassword = input
            state = .repeatPass
            updateUI()
            
        case .repeatPass:
            if input == firstPassword {
                KeychainService.shared.savePassword(input)
                openMainApp()
            } else {
                errorLabel.text = "Пароли не совпадают"
                resetToCreate()
            }
            
        case .enter:
            if KeychainService.shared.checkPassword(input) {
                openMainApp()
            } else {
                errorLabel.text = "Неверный пароль"
                textField.text = nil
            }
            
        }
        
    }
    
    @objc private func cancelTapped() {
        dismiss(animated: true)
    }
    
    private func openMainApp() {
        
        if forceCreateMode {
            dismiss(animated: true)
        } else {
            let tabBar = MainTabBarController()
            tabBar.modalPresentationStyle = .fullScreen
            present(tabBar, animated: true)
        }
    }
    
    
}
