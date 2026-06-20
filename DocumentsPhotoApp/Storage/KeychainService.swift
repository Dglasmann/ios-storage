//
//  KeychainService.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 20.06.2026.
//

import Foundation
import KeychainAccess

final class KeychainService {
    static let shared = KeychainService()
    
    private init() {}
    
    private let keychain = Keychain(service: "com.dglasmann.DocumentsPhotoApp")
    private let passwordKey = "userPassword"
    
    var hasPassword: Bool {
        let value = try? keychain.get(passwordKey)
        return value != nil
    }
    
    func savePassword(_ password: String) {
        try? keychain.set(password, key: passwordKey)
    }
    
    func checkPassword(_ password: String) -> Bool {
        guard let saved = try? keychain.get(passwordKey) else { return false }
        return saved == password
    }
    
    
}
