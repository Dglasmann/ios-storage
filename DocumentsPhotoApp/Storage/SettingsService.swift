
//
//  SettingsService.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 20.06.2026.
//

import Foundation

final class SettingsService {
    
    static let shared = SettingsService()
    
    private init() {
        if defaults.object(forKey: sortKey) == nil {
            defaults.set(true, forKey: sortKey)
        }
    }
    
    private let defaults = UserDefaults.standard
    private let sortKey = "isAscendingSort"
    
    var isAscending: Bool {
        get { defaults.bool(forKey: sortKey)}
        set { defaults.set(newValue, forKey: sortKey) }
    }
}
