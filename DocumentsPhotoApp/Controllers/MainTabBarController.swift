//
//  MainTabBarController.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 20.06.2026.
//

import UIKit

final class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let filesVC = UINavigationController(rootViewController: ViewController())
        filesVC.tabBarItem = UITabBarItem(
            title: "Файлы",
            image: UIImage(systemName: "folder"),
            tag: 0
        )
        
        let settingsVC = UINavigationController(rootViewController: SettingsViewController())
        settingsVC.tabBarItem = UITabBarItem(
            title: "Настройки",
            image: UIImage(systemName: "gearshape"),
            tag: 1
        )
        
        viewControllers = [filesVC, settingsVC]
    }
}
