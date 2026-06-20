//
//  PhotoFileStorage.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 17.06.2026.
//

import UIKit

final class PhotoFileStorage {
    
    private let fileManager = FileManager.default
    
    private var documentsURL: URL {
        fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    func fetchPhotoNames() -> [String] {
        guard let contents = try? fileManager.contentsOfDirectory(atPath: documentsURL.path) else {
            return []
        }
        let jpgs = contents.filter{$0.lowercased().hasSuffix(".jpg") }
        return SettingsService.shared.isAscending
        ? jpgs.sorted()
        : jpgs.sorted(by: >)
    
    }
    
    func image(named name: String) -> UIImage? {
        let fileURL = documentsURL.appendingPathComponent(name)
        guard fileManager.fileExists(atPath: fileURL.path),
              let data = try? Data(contentsOf: fileURL) else {
            return nil
        }
        return UIImage(data: data)
    }
    
    @discardableResult
    func savePhoto(_ image: UIImage) -> String? {
        guard let data = image.jpegData(compressionQuality: 0.9) else { return nil }
        let name = "\(UUID().uuidString).jpg"
        let fileURL = documentsURL.appendingPathComponent(name)
        do {
            try data.write(to: fileURL)
            return name
        } catch {
            print("Ошибка сохранения файла: \(error.localizedDescription)")
            return nil
        }
    }
    
    @discardableResult
    func deletePhoto(named name: String) -> Bool {
        let fileURL = documentsURL.appendingPathComponent(name)
        guard fileManager.fileExists(atPath: fileURL.path) else { return false }
        do {
            try fileManager.removeItem(at: fileURL)
            return true
        } catch {
            print("Ошибка удаления файла: \(error.localizedDescription)")
            return false
        }
    }
}
